Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143688;
	b=d8fDi+vnBuW8UOf87/2ynuxQ6kCmekc+JVmKizzzlIy/RjwTrqpZr4tMxXw4ILS4Yrsm
	 IzMfvbS3gdfhPvTXJ89T4kQuy1QoCS0iW+sZmAwqtgjOOamlmUL/IwUjs53a7po17yqpA
	 6sJhlG271P6lsIHRvo4jW5+7TuMVeBK9a3aAEh2AduqVq23MeODLgZ8JpA9GHum6Gg6PN
	 BUh2NS5ul2lv05gkmnCponFMoFGXFoAH4S4RP+5SjqJAmTEhAvpNg2HA2OaOQjq5PHU80
	 g4HaUpyBRBfQN/ovzfQVZp57RMzNqKKHMtp0tXToJFBajsHPowYwEkzpc5aYIBnUa4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143688;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=O3SJR8x3Y0JxewEB9Vv9cS5dNTxCpgRb4wE2VR62Jt4=;
	b=jIKXSaCuh6KRDcIg9P+xng5OjnDNJwRyvn4Xw+ckoZImp6x2fsMBbtV+KFXQzKo3UKXP
	 kC5rx64blo9zGwMfpYq0FJC9C/pqHosorA+/3AbbQQ2lueuryLrk8jQygQ1+XQnPm9yn8
	 7+M/94pV2l5DuZuJ6mPO4lQEaURb3H/hpJimKvzOnKbVwYKwin9Sk4R4mSahlJo1VTPEH
	 Eo83q5scisnzLI1o1iLd0W9MO2qO7ITBi9D4N9b5ghKBJPuB7O8ayn74nSVsisFijcmF1
	 EY0YmqCcNh15VVHSqHtFxBibKkV3Mb7EaU7h6HoJ16wc6RBB3T94/ONs6bnc2Mk1byg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=YTGOcS89;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E27606A31A
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 20:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=YTGOcS89
DKIM2-Signature:  i=1; m=1; t=1798143685;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PG52ZGltbUBsaXN0cy5saW51eC5kZXY+;
 d=web.de;
 s=s29768273:rsa-sha256:fitU+KWD8D4tNo0CV6PUGnFyve58
   pJHKCmRz1bRbopl8dD0yn/54xu9ge+6JNIhBf4/Hs8iLPYvlXb0VfkOSLmhA0WjsaDqz1xwQDnL
   djo5mXpnWLVjlTIng/k+yehW0hSNn1E7dLeT4PZDEWmxYT45RSFJgwNfVEFepvx9Lusl2Pj0xYy
   je/06GR1FGSUKRPtctubwM1PHUV78D+Jis38H4zyPVGIYjcpd71WTbLEPXVmx50kzVGhgK9J8e9
   SqiXXfeYg69z3M7FRAfRaEqcuc6/7lnOCHc5ybvA1ew6HMk7pziISXV0/dRLbYvzM/2gj0YaDjk
   37FXXniMLkoXYA==;
Message-Instance:  m=1;
 h=sha256:
   JC2dSfpKAXgg38Wzj2GD8Fko0+Nvv0sernuQ0c5uk7o=:
   ruiO0zX/Soh7jghgTffVsC5pA4gKvOm/Axd6Xi9TInM=,
  sha512:
   JELtX7gtp1QkDRDrW+q6mDyVusLqEyCXi9cFZWHmiVuZTqueD/520s/eYDpVqxlTSthrgsfInbRNrjWu055iAw==:
   QmxQHR5MjA3CsW4RDF7LdU7lc3hXzndBzWXrUplrFOynVtdJkYx0n2PePlWiWZOgrMY5xopnFXKrZ4Xyt8vT1w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798143670; x=1798748470; i=markus.elfring@web.de;
	bh=O3SJR8x3Y0JxewEB9Vv9cS5dNTxCpgRb4wE2VR62Jt4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=YTGOcS894ZtBFMCpwh0o/SUw80mkmY52ETvSEm2EXrEYWMU0YVmCjOXbu+6M//Xu
	 16P6Jpjchtvyn75qP1cNP0k0JLCuTBCCnX7rA4mNYDEru7IdufW8FYoCOgTtAF0OV
	 AaZPn72dJISfUIocMj/RXJDUpHtf40XI72Z2HZ9zpJzlzQ49K/tajfNpP53JOcYB1
	 bOeRfQiE33cYcvz8zfO+YIk4Og/DWeh7tneWd6JUp4QhjwAVwShGbeoWPWLCooMR5
	 LWSzcv0NxLLWDt+Ts8Ml8Pk7wjLiZH4awBcmipARMZJhtYjEFrRxWesJZ8AAVpTO8
	 5LOn2L2zxU4XjTYrRg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MqqTV-1yBR5T2D6P-00m5fg; Thu, 24
 Dec 2026 21:21:10 +0100
Message-ID: <e2fe9edc-97d6-4575-87f6-a885aff92366@web.de>
Date: Thu, 24 Dec 2026 21:21:06 +0100
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 nvdimm@lists.linux.dev, Amir Goldstein <amir73il@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, LKML <linux-kernel@vger.kernel.org>,
 kernel-janitors@vger.kernel.org,
 Alison Schofield <alison.schofield@intel.com>, Dan Williams
 <djbw@kernel.org>, Dave Jiang <dave.jiang@intel.com>, Jan Kara
 <jack@suse.cz>, John Groves <jgroves@micron.com>,
 Vishal Verma <vishal.verma@intel.com>, Matthew Wilcox <willy@infradead.org>
References: <20261224092216.7588-1-zhuruofan.zrf@alibaba-inc.com>
Subject: Re: [PATCH v10] fuse: avoid touching torn-down DAX pages on inode
 eviction
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261224092216.7588-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ZS4y/Qj/JMq78dpPv90oW9tPGfd6O2FYu5JCNoh8fe+POg8ojl4
 zctMbfJX11bPynD8RrgRTbE9S/CU7vmlemUeJQ/3DBjAnOFx291sBU8jvxGLpOiO0lpRbQ1
 /coihJlkPcSR69oasoJAcq8ltqgUIpoV7T2R2iQogaxkG/iyFFCgGjBnrTz6pzPubed7gu6
 h8SlIIiw9j4BMmF0cRmjw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:8+BhPRGHI14=;yC7IJY+epPIV8u8IUSkO+JEEoGh
 ZTmcGaD0nnJ44ZNdipkrGEVC/EKl8cOE23tsLP7rg6sXpE5KlxJhrpBmpowcuP5WqCPydlVW/
 ykY3aioxK9HTH45k+iw9DMc5R3evgSBSxwHfOFJIXtHv0TLP7odpIxv36/8h9r3vpQXrQqaQl
 nclAJI/W4SeEjk2Sga6TLgs8v89a98qHzMdfDeOoBpz91V/7UmNfVLcP86u3lH7SG/BXPYX6J
 BryuUMbSqa6WJ+toOp0t17xUQNuPf6y3mVWCdEnayZnCU7OzQMHUn5GsqnIZLCdy3lNFkNSvS
 wHYVfPMebFVrIPCrxG609DFyOz1pVJe8s6/QTAQstzruGqYd2esgxTLPITSC8ptCHjw09NcLi
 2tU8f00GdwHVH9VICeB5F6kF0uCIyyxkxL+zSoI8yLJ+LdoRa7TQ3C0cxhOsKWVJ70aUDbgPS
 w3eAlw2TbRqLpnmfShyrAUkV6GXLP5JBYIPqFRh+r7P9QVyvZQhuxqz/mvyPtWiiLuadYmNHt
 UARAA9/AKQvMtPzDKbrZRTe7/whaC+SqpSg+uJuspqHB4zsdHUc7/v60boRD/wLFr71oBOx/l
 x0UgTvcKlDq13eXdPIpEm0da2Xx2cUCsrTZ9bo+2V9I6O8oA0hpeFgPaS56g1P7xWGDtcU3O5
 Yzu3GrA5WE+RzZ4zfPhaYgwYrMRsqZGdYARc2t3vBQmZMapNoCan+yDVNpu5gm3q57lvnF/vp
 zGIw5MvjVjVpMF4ZEnqnjZKEGZKQqCHXWvDFX0GxZNLKnsBDVtenb3ya0ZVAmkddXbeGUfe6Y
 a25gk5ev0i7h80nvYhhmjqndtIa9YS+EL7ZZjOvdbSBK3vlqIfcOtBSouHkmNayGEynmmCJ6w
 pckSosFEKkA0rl3L96+4xXZze6UxjMF/95mny/rAUew8BZwvGWkh/s+3Lr+ENzNPpDwrNDakP
 yW0djNpmpEVm1lTw6jvSLW3dxicek5Aui9rKRyFPeoFzvUF7oOLEywfjhmWFjGMDQhWC+coLM
 gVt/cfbZTfMFUHwDam1hMFAqUzlHQ3/rgBAZrh+/e97SQHLuEfwLgWwA/5wKLpuzTcOguBDkW
 JcC2py6o62AV+pWE+GtKt6pQLmW25CTmm0uOBPdhwncfvD0e6P4WsXTF7ZHufUP8r/Qf8c/Vk
 F+UqPfOF2Y2u/R4jEcuNHMs0X97UDzKbDQ5o2eQUWB+oBJZjXjV28Xzn9Qb/Rm/i2np3sXviK
 AQ8hNw2150deMT8XVRqWF4odO9L4znAYPD8KrbZlNc3MrIQznSUDvTYsO/Sw6jQ20PNpQHQa1
 ZLrR4aQrfYPkIY4ObR+TbW9xPWTwpz8Km5nDLZk1HcfdlzjpMWjhFdbC1Njcdd9chJS/6GOB+
 ND1PGBGPAGYzH6ELDCPH5LTmGsI8rgISb5MGDXvwwj4+SQusNBefb4strztKOmh+Jcj8ZIwZz
 lW/qe9EkG3cR/uRM3/sL4mSc+Yvsh5ab2mED36nBlSEOYJG4vLZn09xEbc+5UjbbUhtM3bicT
 nNNHOYyymvK/BAG9IswmmjQOebHnruhOukKJWdNBC8t6Pw/pVuOfOkChQIabd9FBLILmXTQ7m
 RpEjWYzUj5Q6dnXRrOG9v7axpO1b0V6AQuPd7wfASOT1Wi0o/Pcx9piGbZlE77lHEPf+wcK8G
 8XknCe5C7AgL5jdRTyVHe6Z6If/1owAgMsuNxhZE7ssg4lF9MwmjCpYd69suQp3u3t+S7oTPC
 WtxCHODg6lp6L/RN1t8WHj8rybprtJewZuvJBobdloDJ7k/JZN6TC/DP+Fp8PUjdgk3xYS/ef
 P1/IXGTSGXnMTbQ9jpGN6YuWTj5sPONU6slzas762fnqph0nLW/dCKHECqz2VC2v9LOR7/LJF
 e0fVsDID5Eqdx3Vc/UCfQ6t6KNaEaqP4loO30jn9FbLo6bYevHFllaq/rLoWFfq6HN9FrLqME
 EZ9jx3Ug8Xi7iY6uhVg3kF4KaMP08tCtsJX+uWWY4khLGw2+AJjD7r7fN5qNXmR0GQ/LhbmcU
 2zqsm+fj1W3YNp4lFEijvlL/WgcLbxzm6I017j2TRQeRC1PcLTaA3o+vQA5KZuBBsWOcdT0eo
 8HZRVeYLFGHAG5JoHuHhHXTYyUhcsPLSk1XS++FLFkA93omzbPH1sQ1NH4upTAeivcDIN41tl
 5EJUOLcIaXqZYRQVc377ajbD2SX7GYR4NXr32FQBFPqGh3oXK5O4Qmkl/vhoJJTwwnRK6cn/7
 rn1tq3a/bxynmFS95VXYe11WO8b83pn1TvEckjsQRwg5hqk64/5PuVzoZ506n37kjsmj9Umru
 CkIJ9ZAZFbIULPfKqJq/HVrW+vC2eAz1MQdTAnsV2mUxh86Hp+JLN+ky3ToAMqglWWu4mSanX
 8ET8Rnlu7s3pv8jKzqW3YEnImT1zMjJ7NeMM1Cd92Zotk3O4rU/kh2C9c149TFZgpRkX3bF0q
 qeROAl3jJFLz1RmNRLDZeOOEYFzRxpCQrkP5WmmcjSI3hRTREZlFavqdJxk6Kqy2r9hEiLBd2
 aQdEFeG7voQYbuUNl5w7VkcoMTQL1KSXm9XaubkzO8OUKPlFx4EBRIxbe/lROyFOlN5kiqW0R
 EHpgOJG889cQfwalw811OacI4JxL2PvhyhGLhwUDsg63758NXs1Q8Aqz+CErb+zPT5XZDFVwa
 0IL+2BXpaMFaqaQZZJj5NLqZkpNyQzkWZik98FcKBAJ/c+MsplWE1m1chSWDcJkaF6qoy1F30
 lKMjLfVkT4CWeQSVSjbny5tbVWGiFqecLmtyHQNrXYqkFvI9liIgIww+Wr9yVBeCEyajYiiVx
 qmE8Yy6imkWz+srV2cVt6dwZZL8Hp+qWeadbP73Mjnxr+NPvieP4qJtVQvfQLbIzVJ6bnbN8E
 IrwtoWxIMod7cBJ+Ct8h7gXjsB11hK/+ttEfqV3D1LyUKjBqygnKUrvLw54yQdxtQNxfJgTcI
 cfFkQEDdIDI1costiwuRU4VrH+x2RQKobaiYOVjvSUkkADnE5J8NV8CVKuQ6apF2uMGt7DP6r
 t2a3m4+a4i0RJBQPTmcC1lAqr6LSbbRtKB2/F3MTqE0yZ86Gbpi9xjPWDE3ZjwrN5/VkkyWPA
 4ibx3F8yIeQmaYUiOqUaI9bGhO1OdOLgO1UxAMFCOldEhs1UMixv7Vxedeh20JgzJP1WPs1W5
 FVEzle/V/65aEkIGu9c5O9G4qg1rkL39+KFMS+DQVANn5TJITV5Ga8Q402Am8YyOou3iOWQGh
 V9gF9Drgul0hn22AS5vSKQJW/s30w5LNL9XZY10tcIL5GA2cLnB23jvgt78rr6auneQERWcCS
 bZ0UEUwrMBeeYVTfjmdWRxHchwUQZA/EGQxAjI5TFmAJa5JClMnWvixro5XCw1o0jM0W7Zxyf
 VfYvABbTM6l8tDNZQ1Q6YyUC9eJ5haEvSnqy/bDXNqQ4m0RM9VxnH+cylrx6hEI63p3zY4hjV
 83Ogxnu5ZQSAFsaLltVmMHOPBCxI+HpBLah4VVAHUJ1L7e2HUV5NAqYsFyk4i6v3rYfuapUcg
 0E/z9siNEvLgeGyJXboon//rQo5dqyER+TbzgykZDf5OLcx3hfhrUpclEQNmBRd4UVDCNEXnW
 OcGsx4PcAi8jlnKtoOBMavIEvHSQebFT1LaXTycBb5+gmskYa+6jghcy2XT/81CuYG6lqzIO2
 D23bSI0e9i9dKByelWTi910qAY0exyM8kQklQmoNHszF+9FEhXNdOloIA9eACSKmowOv+g52w
 o3GLcHT1WUvUoEFtQC8IaORN65YpgsfgLwq/EHXknqFZDOl8yLdD/1WZOv58+732ZeB/bmUR2
 OC7QdGcZbfour5fVGcSxscB+Iiu2F7Obk9GRIb1aVnjgoi4be3EyoGnbdrKo8mLLEKKyjYK1k
 e6YqDWt+2yeR3tEdEIFfaPY5I57fA4he1WxqEF/4cz5GZmxPV2PplRX+TuAPNCn22dbl/omzo
 qWX7pUdobtC4KHfjPQBTqrMyWioD77R4OBe2qFUtmkzJ5iV45v65gm1aWch8HaEAe8QUCgela
 sfqAmFaVnDaXe50mM/0vRADZKHI1Zk2lmFh4uH2FLDAhoiE/pLLRW/DuFhn3kbBThRXezMyPn
 tX1lQqFQeWmEGEHi4c07qtXSbJ0G5mCFHERXSq4AJ6RMjjpCJpBL03vRp6ZMYiqGZPSMzKMVr
 q7TPVHTVmtoqt8v1p0XcavzSSvCaNhntxuYEnRAlOQNGfYSfzr3iUqEt86WleJTrn0tfgd6iu
 5OE/5Sabvt91I3C/bldzdxh9Y3zgQiUuJXYGpshvK/UsRzSw+klE4HoljNYd49NLSJfxVE0ne
 ot2fGuzh07PzWo9pe2FlWv0iIbOHCW+gdTa7Xs9AoExVV5jFiIVVIv0xCi2LxFJOMp7vicUVT
 ZexInTtSqcPHFMMVapuPeH2Jq4dS2FrBu+wiBUABzdf4vUFV5gCROdIQgMs9TB6XQKko9d4zo
 Z7UKNhHH0aIT3nvHehm0eUBi7s0HdSQdg0Pqfe/bozT4C+PAIeWL4ecpFCo4St/UgUprAHzoX
 TvGe3okTpMzVXgclVCDakGfveENiUtWkFIaTxqE5VXKYaS8VG2T50FBrSF32ktYqipP3nBP93
 2KlbxWcOqGjC5UEi4o0CZMU/PiXNaXoPh8QHPFAmf09qIDpKmVfe30D2sB/xL+uILzQn0oItG
 xwCJtK8o59SRGgX+jO563GJzOn/Fkhr/aHhS/mi7YIoGTj8qtS8gP6MWBVZk9MjdoF+H21Zl3
 xz8R1WySJBbR/oW0OMBWH3TL3vmaP0+q1VBh3FdZbeeM/FpvwKe1O3iqJIXHYV+MY6MG9Ix9X
 Re5k/FpokAUJw62y4PnwxxruxHqoCk4NxyaD8Sh+1FyrIghhOhgjoRMdTAbF4VV4H1RimsFAa
 3l6PYC5kBsA7ipn0MQ9LCIAwTeoCYw6OS5yyjI5HKLyI6zvDDF4Ug2izFUMYSZjQxgKrQRSfx
 yzzZbF7p0bU+T7a8Bm1IEU6UgrhrZtuWH8cDiT2TtomTnCZS905aFzQIQTfw8DOwP0p1pyNeX
 4tqihR4U+RGyzZIKHG5UrYj3E1XxQSegBx4/70CKk2rmIcGUUGKVGWudMvlm83LmqgxyY1n2B
 5dGt11tv9XtuyzKa8NdPaMZKv06L5VFB94WpHJRs1aGbSaaK2Qfe+JtSvaRLmyOIScCtPW5Y2
 EP0E+/pQQJi+Gn7inA/7OdmPt0Y6RupkfuRL5VideVYly8luv7H8HPzBGUsp+il6PnKWSfnre
 Bpt23pIwkNqRWjwVk4PdEbBpKbNdWmu3a8Ohs0VVOsMoqrgGMkFvyopf3huPE31u1R8n4wWUD
 73OpoMvylTY1efW69BSM7oruuBNg2SZlWJ45xP3q5t/hOjhF+5EI18zJzhqm+sFUpaOpJoHdT
 Y7AXGZ8yPfRKXqTn8uaeHwdvdKc2Tb+rIi/dtilA4vk0H2YvJxEomMIDEmDhbEoAzDVaxzz9d
 puaUaW/zG6UqgL9UIq7TMWoJ0oqRpQvh6VsjVWh0s9P73SwqhENNS23qgliNyjLo0xDqiXNI4
 mdLjSqt/uRwjYWwXswoqR5Q0uKdCmV1oabwUG4LSK4QxPwguUrB7VGymxlNv3uF9PkN2bkxs9
 /EKTMSyv/+o124/mBi7+JQN39cRsSmACvWKyWw4roHGEKpG/3LkH+saQG/TJu0IJkMoJsB4vf
 S4UMHwq3W8EV5VhyeTPEbGjzcwdg/JwF11cx2rZEYTgKmUUnxF9p89eyaCU4Xx9dvP3sMfWem
 tRKRNgBcXEfUWlznkV9MHuHwTlrtBNW9+GfD0ZvoX7Rv31NrMo9ptP/BrOH1fINAo3ZKIWYbo
 itztyAxR+hEn4Y4JpCUKGqsbTsl6QWXdsLmsEgQYqtdJhyEMv7OcAUezdhQ24swhe6+OnRZs+
 MdmzV0I5BzcZrdiybcSM+MGQzqEMNuvlzsFPUxa1hNLc7knpZGx5URJZRwptUsa0/u0MQbMU8
 EN6VFcKPYnP6mpIr1sBxPRJblg1V53MTlDPepERGo0uek7ZLcvECIA2N2Eq1fVHGaBOMneyeI
 lHi/DWlBbbJBNDwZt7Ga5weSxJViaeKgm9nb2WQCPqeyQsWjwim20fOMFsg+U+Al5l6k7II8M
 ly6L1riMlD6h0YGg7cbmU2PSzUEiph1xgXO5ypp5VIOF3+Cw7XLkNPF/j2CzJQp5mJpPI3yaA
 dGZktViy3OPxd3gVrAch0cB7u5zFkaNpGEh5XYKzKmf9BPgffRgChYQl90jzAYJYRzV7FekTk
 J7JbFEnmgEI3WF2K/k5Cno98FJTzx/Y7H0LMFZNLsbp+XJih4euAaYJ/rRM6qUTNWZLaZWa18
 h7s78OCqvdCz/Aho5KJyR63lGU3OX/h5+fpfWHw369nkP3Y0fuq/rx2CVVzqYd/vdeGAbu21n
 YxZjzzT45nI+mYCaQM/7yYV5+A1+Qrh/yNncx3Uge9y1Gkso1RYnzPXInC7f0g6Q0nGsYFs+6
 3ffrNcJJB6+I5iXiaayKd4hkHBID87wdmtLLawTLU/Mdb2NQRdaL9Od8PfKDad4nd/TYhSQn0
 qYqoXAknERmqYpy9ksX2xM6/PiNagUGxNixiRoz2iYqDsZx9R8ZQXIvqlOVwx72Ffl6x9nJEq
 2XJhtJlDfYZx46CVBIqBVugs/wsn0nMT31Scq/PqSUlt3hXZsN6dgQV+oY+y+Uft4me4BJ07I
 KQ1v3lgs+Rd7MRxLwb0QLXgBXjpB3Vw515/+1lC09hFsLPdKoxewgQVIXt3EhTLBsj1bNWfND
 QWUNRbE+jnqgi+KfFZJ44Kgnf0Kc0elLVyIo8WQwvCI3azfQzta1Xzn9Dq3opz7YUNPfr7nYP
 Gj0QoqnDAS4KEt5V2Z00qRRYAXZnuu7RTZfbVf9uxNidqRN/1vxJbnmTHoDvhDr80go0oD4m+
 ZF+yYLTRGY9UmX7Hdp/BngNVq4mVj3iLWHhftKtS0xPxMQnv1xZJPQ7sLhPppaUfzZJasCF0U
 UUxbZNddReU203iCue1RnuKjuNUsnu7eDGWumX63URI0Y3xXaxG5CWOdFSeQ7/3hxLvnwLYJE
 7lXiiXT9wlVslGOXTkOFOzkjO5xzINrU0wDlqqymeQ8JVfgwSTX8Zx6NlIQuXqQ3UhDXML29Q
 YRzTmttA5mc4uQ+D0GbtcvpXF9al+eHm821AAERSayNlIbqduur09bpZydpGcBZQvPcCOkFPr
 BlT44Q9+kdHPVOcI76Qhw2qIRss2Aiw9CPNKgb+rPyWRiuCayZe7YEbXRMLA4rtbUI3YeMECz
 x7NoUUoB6XqU4+a8MMX7GDLR

=E2=80=A6
> +++ b/fs/dax.c
=E2=80=A6
> +static void dax_fsdev_evict_idle_fn(struct work_struct *work)
> +{
> +	int seq;
> +
> +	mutex_lock(&dax_fsdev_evict_mutex);
=E2=80=A6
> +	WRITE_ONCE(dax_fsdev_evicting.active, false);
> +	mutex_unlock(&dax_fsdev_evict_mutex);
> +}
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(mutex=
)(&dax_fsdev_evict_mutex);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
