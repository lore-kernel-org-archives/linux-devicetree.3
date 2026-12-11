Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002586;
	b=KVJ3Ub8sPy7wbDdrNYeDiVxOH/sK6YF0OuDnnk14BS4MR9tcouo2SHF5YS3WDJRq6ygQ
	 CO6PnLRwejQAu80Yyym23nyCCcCMDJ+d8C28F4Anp+MjpUBD6cm+csht5dXxhMuKHUsEB
	 tPNRzvW90cFaBhL2XOMEckz5M77k7RRoT9ey0HVvT4Qyjdk7XZcGdS+8isGMltBSoQHoS
	 jSn4RRz8sffWRNI9LMHXIt7LPbTFpfLat7W0Rp1i2rwhF1csO1q7lcyQiSHFkSDODaNHj
	 aLgCiP0yOMAXcRJO9U+fCgwEr/yXd/iLxfKmWnbIx7WELqtDvhSwgSgD9Nt03IP6qEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
	b=vpYxZFpeLw+GLqfvqmrMkIndeODHcsLVpbnHZYKUcN2Jl5KGg3gU89P78JeyGVLtP15K
	 I95Yj3UMgl875HbYkZuOyqZDOWLaAMTMRv8/6EJho3sW7JQKIfPlD5EX0mZjBewCz2tNO
	 Z/qfYavSNSaJIG9Z0cl/s31Ed/mLwL9yurYGFkVKFXb89BaSLRLcpxI8uw/3s5S84xUfS
	 cbYm51uwkqgciNuDNqpwsVBg65KLKTBy4fN0H8SfbFZA79gnBpBH5aglVrM+2RyVoMDLd
	 6iEWy1lWmBPN9WOxCvter/CowNQvqH1//0RHiiK02dWSOOvWwnPwguKkvMgfPqoqVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0fDfbKf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ikD/Affr";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C85606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0fDfbKf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ikD/Affr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvGXM946311
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:23:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gKHNN+rB6kM
	LOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=; b=F0fDfbKfBwpRlXVvnH6blnQs1ni
	eGusfugWfhzkcSxyr3hnud62lzmh77XUA5ON8N1zp0WxdFHJTgKz8M8HR7ZMUChv
	3gDA9q53dQ8F2bGtl9Th4Al9l/iYZ5ZJoTQ4uwptGTEqJtMdecfXF7kwsF2ljZVf
	STeRVy1w9BmBDPZ56TImh7kr2OFFIlN8xbPHJg8R0jvV4fA5yhwL/xXMxqOoJ1rw
	NRuL+Ee1IPDSFTvsV9Lwr8zs4JgDhTNkZwJ88656ECe5BkdJdRbYo7SWbmx2D/+G
	I+2BkzsUrYaV8gpDWVlyIkeIe+z4M6WKL4muZeK8LZQ2gMZPGUV6gsuO0TA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hu7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:23:05 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so575700b3a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002585; x=1797607385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
        b=ikD/AffrU18rt3rDyGxWjToJKC3Em4S4a9q6QrvdgJ8ufJou+dt2vA8d/5/woUo3tV
         nMlusB/d3WabDulOVwyWt5930TfiJNJ53QJNDf94lV5w6h51YvGlWRRHhCq995IH2b3D
         rOTNXu471/vR5/wz0IkslV6Z48OzJiwigQviLkqAfri7Dslhxiue4VXa++uZrhb7f6ck
         QW3i0P9E+gbJduBkGr9i87MQvo1ce4ewP7lTZN0NuGb54qtmDB5lW0k6SDoD0ZqezUlZ
         zSp7Vm8IXEAf0tu3QYTEtBb7ZMwWv0OwaMTSe3z/f72O7Gk7nLKJpidf5vOcsrW8jg4M
         K0yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002585; x=1797607385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
        b=e8N+fi7YkGi0qPaZoZnXNx6rNLEGjkaC2T2cFcVr5p5i50NQl7INXUlLvTyuECcZ0K
         eTSs731XCqdcELfpNM2xiUF47mjH1sFYRmBif8dgauGM7D8BHlo2NP7e6OQPlQ1ZcWjd
         mof0P1ddFRP5jP3ib9PyqT3SbsldjFn/p856W0LQyjsNNJNKDN1nPc/uUQ8Ln0Ryu8bw
         FrTXVCNuE0A/hpsNymljqiTfBuqd/DIiA8yRwHyH2iSJg3lEBLfU6z3Q4L2s88w5awfo
         w0T2dDPxo5RWDkEliZ6VrVC24nO76rmJmEYskeojrnIRMuMA4ois/18FchUCBwHgcgLs
         2GbA==
X-Forwarded-Encrypted: i=1; AL+hErFlUQARMcAb0OpQloYqgSAPKQ/C0UCK5JwM6MYyb812MASwX44tUYd01g49GNtgeUjEN3lVf3SiZF9/@vger.kernel.org
X-Gm-Message-State: AB4q+uGxIQSyiHpfGItNRNzqsjWrPchWE9IOx/dmQDTN4li8WaZ3bftu
	IbBhb1EVHZzsUjoCQm891lkNlvx7z9yBWt4GQrxjk4wQLpc5Iqws/2Gnm2hL5tuMMkaxI00nvhb
	8gXUaocdP1p8sKWBu847x2DiNv75KkOPMNT18OFcdPuoe/3FegeO2/LWQ2PSwylah
X-Gm-Gg: AZFdTZfMYGxzdDiRT7Nuu6FwLuJitxUo2PAl9Y1+LVCFTHQ9m0v6r76OEM5Bth7dVeS
	Zrbu+GZGKuoWvmitojWNSACF4y0YbRTtw0Bzeee/d0DCXG+HPIVog4FsE84CQMZXskvSr8RB8si
	4hh0Zq/Slg/XCV8IiRkXaLqM8msuwd+jkzH9NxoYG1vea99V81JPqfMj/kCbXcxIWezRd5dXxN0
	oPoNtZP3wcKEq04UIqg46VD4rXTj2MNOtbiWQn/iL9l5ePGPWPWyACmw59vdtoIIu8HMvM4uBDf
	xBGLtqlWjJMUNXqhrs8Ykb97V84uV7Y0yCK1479+FTpjJXNjNd3tvW38KL7UETxQf7GWOCOg9c7
	yoGSkj36NbjvXDfPv3oA6te+TZwuEPejNYGNZ2zuRNfnSqWqOGA66xs9tJlMJUqz2lvtZPUcdVQ
	heulIdoRAsBekWcaiFShgmlN3OdjjHta/x7F35lGvSpdI9T+s83dEQbZXU
X-Received: by 2002:a05:6a00:1805:b0:8e0:2018:1490 with SMTP id d2e1a72fcca58-8e86ff17530mr1211329b3a.19.1797002584584;
        Fri, 11 Dec 2026 07:23:04 -0800 (PST)
X-Received: by 2002:a05:6a00:1805:b0:8e0:2018:1490 with SMTP id d2e1a72fcca58-8e86ff17530mr1211309b3a.19.1797002584056;
        Fri, 11 Dec 2026 07:23:04 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm2049074b3a.43.2026.12.11.07.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:03 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: thermal: Add Seca TSENS compatible
Date: Fri, 11 Dec 2026 20:52:58 +0530
Message-ID: <20261211152258.1300224-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com>
References: <2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXxJwJ9iy6rOE5
 Rk11WoFK6JGLjIIlb9bTtwDmp1IeItRb2WCs6Tzpw9Qfw7TIqJNCNqDjXE5Bc4oVXD5Fa+rCEjS
 klm5iYm1n/t+wrZ3VpE+y3slcF5O8s79xcXZgeKuBxpsZe+xmS9JsUoL0vAm9OhZYI09EyOwu4j
 mO/EguV3KS1nyFBa9gle1+POj4G3rAyZ9iDVRAE6ZCGMXGO/AikT/FJC1/r+2ksMaWvz1eBPm7u
 6EQkEyyW0kpx6fUtBmFNop30MDN+UZUOjCBXoeHZfHzsQv5/Q6/Bqa07vKci4os+WBXpqlajg6c
 YY2HYMET4bD3/ym3JTZw+qnU0CSyI69oIr+JVU82uHmxSd4M0JKO8cPQo5yQWy6o0OeZtf5uwZD
 YDBWbcGpfQSFo3VLya4NN8npE2Ac0IlBjU4zQuZgtJg1sQq2aiCPF1/RN2iBh/sdu5eCP4Ro0cO
 cFSE/5MauL470mRwnfQ==
X-Proofpoint-ORIG-GUID: mLQ4UdefxZ8IMpjYML7KFlFU1r1sMxhV
X-Proofpoint-GUID: mLQ4UdefxZ8IMpjYML7KFlFU1r1sMxhV
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1559 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1wLGGuv70mGL5rL_FvgA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX1hnKpDCVojFf
 MUp/UOBrp6CvDFysRdUdsfV6INQt4mIbqKSIQ5Fi1MhnuWJDArQB1f5fPAvlFW1wpN7lxWhz/yx
 +R5Lfj/Zne/hrzqjhxez+dguD5O0XDA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061

Superseded by v2, please drop this one:
https://lore.kernel.org/r/5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com

Yadu
