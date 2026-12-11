Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001130;
	b=V8Uvrw+0LJaXQEO6tyJJvJlsFuMYF9OzYkAaxE9+voNvwOh9kIKQQWNMY4LcK7rmJo5E
	 k9AoOcU6fda8RUvQoiZ6lzotVmBbF65/v8gNLdfncPxzRHX6OMXZjQBssoNeloMI4RQoE
	 tsLPp2kcH6olJS7xzYhip4XBeTrxC7xSCfD6+fltlvpcTPoOZm/KiZOUSl5NF23A+XjEI
	 Gkt56YTVgZqY2uomTouBhA/bLvwiNxwy6HYb4nIgQc9GyIPrJuXDEYyYZwdYPBE7gBe2l
	 ZdrKegq8shsigl0VgStZteotLXDNqnOXpBTVsMHewsmCK+m+fUnjrbo3GJLPdCCda/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
	b=rYRxIAaaAjgGh49ttkcnQajQikMYQvgTHMcTfdUTXr0+R1myfuQ4in7NunsNKbS3yM4l
	 4QEpbeRRvCSIb3vwZ/NlVoqKQ/U5sKRaVuovZLlLvxFNP9b1vVHcPqYv5LcA34p3+a5z2
	 zZS3+uLit4by8oUT/OwVO0m88H0zTjb3yx1KfHegsstILuhQhYHrU/tMPXhKNdAAGg/rt
	 yukLTv68AGxtYKTA0CrVZN4saHMTKNGo0WYmUlif8w9VdxtJXedhMrJ2IkeJeh7hba4cN
	 MxFpx53c3qZcdO2I9gDhCWsEnWT68/g1szDaD5M/h2Nac926/t+oIdVfP6hofF5nBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65971606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65971606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvY5U2282324
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:58:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d0+qVhZb4dn
	sMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=; b=VKo9NHWC8wKsVfkvCH8JsqIZ8az
	kE1CYXgdbkUNjtnUAvRzzsIpre6x4WwxTiwOcG8MyqANm6wsUGNXI5couGp52aNL
	XhrRPuDI/G0V3xBYJlCA9NWz2glkhYej73hI1c7WMthrkU1U9qmtOgpLXv89NVVJ
	61A4lLmyTvovW2rbApmTk2zvnxQjLVenW8HPcB03InaVanSPs+lSeIzSakSC4+/s
	5l3KXgH5ZJAGqIM+g2UgEFNGc6RgR2SRmjeW9FkfwES2BzuEbpTUm4Zf1OCS2J+R
	0jVWBbk8ZAJYbTDY5cAFw/5Kj/lkimSu/w4hKLmClsU/8sOP+Oz1cgI8g5A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1qdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:58:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1103267a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001129; x=1797605929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=dp+Mcn8B1RnQT63li3/oNt+kxSznRxdk8EnqOieiY8iTbWq9a4vt2eWpS73HWNxSjt
         ZuXVB6C6T8qqHyOfcNqeffylb5cC3wqT5i1bv+YEzmlGrNYOTbqMDkXddnuGW8hJ5NY8
         XjXkgZBO9jAvHQ13Vf4m0s0TxEbe1PIfZoK/uio+eDBORFDDEzRNa5df4aiKFoGr0+N0
         VEW2oPqyAKsl37himkK4go/woYdiytdkR+hXU3qlCymLExxMbXW7gjYO3OTh9xyNya+x
         0vmNX3Dxvn/jNcFaNf5dmxMG3pLxQ2vIKfwapVog/ra+/GiJ0jtR++AV7MEDZQHQlg8k
         fNPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001129; x=1797605929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=oV2KYKr+hzPj+VN8bjHnVHAJpOgxTzSkZX5xW9uJItqsY3N/qRRnbYWkXCS7n2JJq3
         fyPVOgh39i5c2+JDg2WnNBsa7Z7MRrgFLmKCK+m+8QUR+lXB4C8M/RSgqVAOu358SY3a
         vCOL37RFXz0wwmaXexxKJxMprdXV8uTIwlhrz7mrPidoeiTJiXH0DmlOT14gTD+lxXfs
         Hg7Q1tbO3f7R9IiYQmMtwnFluCX69r0WintkFrSGc0q1PspIpbRVLa92lK6XCTs4oE3w
         WEMBXSLr9NEDMg63JqZVddvuxX+Sffh6av/Vu8fp8npxQM1tF7I/XXE5MpnguwfGuQNl
         24Uw==
X-Forwarded-Encrypted: i=1; AL+hErGZaK6kAQJWMTMAyi09h4VLbDvexu583s0ithlEkkNB0xv/9GXH7DiHqRy5BqOnrUF006Fj71tzr3b3@vger.kernel.org
X-Gm-Message-State: AB4q+uFGeTWAX8DR6V7heurVqolNnESzb76bkkeUuTHbKGiNV92JoFgk
	KNFC7XmsZGnfKCwGLi9zyH+oL0RN4gPTy+/6qeZ2JUfek8UKaE2yKRfshK6r7hmsNesjJL7O9ld
	6OLJ9Zw1VQiJK4usYNhPo1YFxxCsAkpIlyKPVbTKqtAnngDLaH/Cb+mNLRLQ1+UKF
X-Gm-Gg: AZFdTZc2ewplsvp9cf78lR3O1fkrglx7tn+ie3pZCyvBjqS885NhXXmQcj7wMSmUh+N
	VlflPYC5qmV5/WK47wVXrn8E6tdWt0mr4bfgeuU9GN+ic4t1pNI/pxWxcUjmf1EB6ydV1oRH8vY
	Olor+zcWzK7P3avbeeAyCxau9r5MplzH7zrTMJMH6i61+ihWaJggGRmPrdNf2BhVnLUcG2kae6M
	MsFs/1lFxO/etdVVfg28UDkew33SoWiTCMkaR9D6AIVntOnizn3BJHN51syS53PV9ovz55AXlsk
	BRwJYZkN5uT5GAlkRoVNrkVe3ZSqbdRSXoL17y3zh41JGsjBiztDGVOj3K/ZqTvBnAbC99R9V/3
	QEOuN2+zC2KCbNLjHSkM/HqQasFC1LqFBQhhKvffyp08I7nu+PwKuBhAija8JPjHy7TACQKODCa
	VaeiDL2fd1/A7572SXX62l1qWt00OH3isL/LHxEFDwejm4luGIixKit8s=
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468858a91.15.1797001128887;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468829a91.15.1797001128323;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2622204a91.2.2026.12.11.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Fri, 11 Dec 2026 20:28:41 +0530
Message-ID: <20261211145841.1261977-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
References: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX+b3qZ0Hqcfq1
 WO2M2XboaFu0yJCs2lvKtgKb/N6zklladCrmxG0E1wafm1bYDtfmHdoOQ8dD4y5yccqteTzRIrC
 KQufyxnWBJ6gFVrheZQDvVyE6e88pjU=
X-Proofpoint-ORIG-GUID: 2pAoVacPOmN6WcDl1g3zXnb20ddf5nX0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX96ePgJt9aku9
 FlsSEE3ri5XK6qPPaObABKdltECtJIAMYZr5VvgaA9tnh31iA/ihHtihLAd3xECwKjkG9jed5Hc
 AnpV3PS6ZNqsMM/vcMZvyAulmOit8CMb+dUXX2PDPrHDrUyDwuSwfSBmMuiFaZCtmuLInepvEmi
 9RkbBnnnnPvltyMHWWf00YfDJfGJ1QjbM4MCqk578KRJoS4H6SkO1/wz2ZbUvsorBwwfVnM7JGN
 ynla/3Tt/1wnz9tgijbC7KXvCyvUPubYLGG/CaN92gcEGTvG9HyYVMTInPiCl651ssrGacKpttL
 1cIvasImkivL086LKkxv6+h2qps591smMlq2SojvE7rtD6JCkaVnS1NiLpX4BTfV2M5elxMzje1
 nD7of/fKJUnJnFJTvWzxrVDHosEmRldzeuZuNuvC0MvqFSTwXQJsvRw0b5OOH4TuBjRj9ZAGUjX
 5rHObxNqtEri+E4E+AQ==
X-Proofpoint-GUID: 2pAoVacPOmN6WcDl1g3zXnb20ddf5nX0
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0fa9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lyWWFILrSlIJG-8nHvwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com

Yadu
