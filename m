Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890133;
	b=TzRdRGD318YHt54bwaLLmngup6pwDO/Mo5o3/Uxm1xx8mWZxE3ZPJ+Ib/SDZP2xOCuuR
	 SMJxpw1uQjP1kG2ELHEmCT5lh7h90YShVSo3RtzNF8LKIRd3MDy90B/ZE5VKsRZViDNY3
	 IIzpz8/qurf0MCKGr5nM2JxQbgX+A7ca3iRI736Ae13LogRKQf1wjoZbkcf4Y4ZcOLviN
	 YaV0RxtweI8KlG6SZMlvGmKmAEWaNkAeY0chHzduQHxPkVUd1ghmHjsoFEp01KReRX+1N
	 fFrvicWer8zYI4H/DM2Lk5EFsDXc5Ut810oE3qP6GgQI+NQp0zxTAkBQo/Fd/BGH2iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
	b=lK/GOHzBsH3M2HCD4iBDwCq/cgsTOsrR8XQHV2NO0a7Ix2SvRMlg3KDKQsbiX/ghy2Zo
	 4YawWaFHvft6XvFvnTAAL/Hy10BBm6e0zQBbS2W5ttbiMHV5jctUcTNa0ZzGKDtz0YTEv
	 Hc8tSX1m7oDVEL+rBuXIDwwQWdOusSSFM3mN1CPmum94ZepP4Te8UlXbmMeH1fyVvWDew
	 0LpmmX9XbZpK4a75kqqopmfcrQak7FC4vnzzdiALCZmYo2F8HIZdPjIOcATa+2+dSNCdz
	 BT2CMN1swYmjCCMHAKIUaR2La4tmJpJK698gIZicqkZ77o51hdL2yk8oCXnszJkcWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZyJNDBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXiz0v8l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4592B606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4592B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZyJNDBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXiz0v8l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLLDp7R1665905
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=; b=VZyJNDBQSownPYco
	YdlVZqvd8TC5BwJ2VexKgWeXMlPnvpv8jORG7iMLPLEFmXPfa276C2f066QXSOll
	BI/cxkeBsQF/NkPXFaX+ILcW2rgFjE9WoEet+ZcmAIvviKmmf//nLiWIVSOT75Z0
	+5uK8HFB8SEWSnlGnfIATDifXGF+OUWrOqIIahbEnSvM+eC2uPaOFWKgCt0sim49
	qm+k8dREUjsq0w9lKHHBqU5s6Ndc/z1mLIwlUEJ+XN5aUvKI3oz5C4VJaEwiCAF9
	RotujHUcA/r42/1V5IYPYwMLkWOYIkOB44NOM9N6Vu6UWEUsjzu7b8hJaAT6c9PW
	wlhcSA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug83e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:55:32 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-681e767361fso444259d50.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797890131; x=1798494931; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
        b=CXiz0v8le+iTLJ6AHK2xRT/hmoS7fvWeW+QWIT8nXlN/AOziHfjP6Q//3el0/OCFn5
         DblVDGGBmHk+gcjBYVZqHaHnrbN/QnWc26MBxlFuG3lblvdP0QaSuhABrtp0dFy+Rsbx
         uJQrXczVVAyFEC1vKdmyeP/up4OpOg4PTfghYjBMGMxAEwMQwzF9jEvEMLQ9JhxApck7
         CjO3bgAa3bGT/wPPuiMHULnHMFWMGl+kzm6c6VmgaiYNLv7spq4H9WkGuqzquruNkDx6
         MQCPaSPMw27z3QeK+3TwrTs63+yi0bGHZc1urpaogcdMAJ/o+7ZM9aHvw0WudrdbDRYA
         wUgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890131; x=1798494931;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
        b=fub41mwHwLIEholN6C0uLbG4NSXz53D+tjguZM52T8LkZaup4MzOvRo9CoMakx4t09
         nKzhS7lWf/NQjFsXCydkba8WxmQL7mN+iz5caNfe3Cy8YTmMxYP41u4z5Xerhn/aa2CN
         c/zf8owYpYyztyC/LolMR7M0ncSmr3i6TOi5I1NcMxaFeXQ0RWRt11QhueihV9SNfQ/s
         CqMzhoXObWXF28JBXSRad+zCcuuldIganeh6zbBJ9oki+6R2evLKrOBaaYdFzzWem9k6
         F5Qql/fP++Zat9Bd/q3DtEoibleNYN7DOz2RGvlW/KbnfwPCWI1uUNZP7PXLzBaGviiB
         41KA==
X-Forwarded-Encrypted: i=1; AL+hErHktDjGJWKb7UG1WCt4T8789sDl2fc8+uwbw5kojb/Pqe5AlZMawf9DlwmLlitRFTZVCN8HzZ2w9c2P@vger.kernel.org
X-Gm-Message-State: AB4q+uHposplUxal4XLYLfr4fsLaC/2y2YhYz7x/X8H7dezoNsWirjZd
	iadoYHy5UJCjz1e3L9ho4rIyDItVXfQIgm27cv7C44dgaq4IlhIiq/vHqlANrRMzgMYtDBhujHk
	PHWI7u5jEKj4ZY61xitG93CS64qUEG2vzNojuVi2DUW+Wi4JZCLIB58M2W9rIUcys
X-Gm-Gg: AZFdTZe9H7AAwb4BRKXfcdAKZ8PBx1dojJr4vmxH/ioa5GBdMtxGqm24f7YPwcfOerV
	HThwZPRMp9cSqHjJ/RNfuI5xMMJgpw2hUbXg3J34O/T51jqnk1GgjFZTeYgoQeneu/rbagUTi3U
	iOJozDvOHqTQjR2xDC5BmWzuxoUbQI2WsrrZFf8KfSaHnx5r7e1ADO2/S/27Wh5DGjj88bX0pBX
	VUct8fBh9miMk1vrYpauSVU80Pgje/3hSLdbeyZHcRDxeTXPc67KxvN2xJyyHrCnRpYQIPjxa/n
	X66fYa7o/MO3VzMZPpupG1j1fiCFMn7joSc/wWeoWVfk9IIYEdxjxfsWq3zRkzB6ix0x881hXpJ
	gIQuuh4kjv/RColM7PC5MPbq7V2dq3Cdj+jxGBhnX8YqV67j8SwKAFaoW+L+gKams0QWRiDZDgX
	Kfcs+bSYj04REvu01ndrpOAjeK+kqjxmuvryWG9u+Fr872kFUzOwjYGRs=
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id 956f58d0204a3-6820eb5de78mr29569d50.78.1797890131383;
        Mon, 21 Dec 2026 13:55:31 -0800 (PST)
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id 956f58d0204a3-6820eb5de78mr29554d50.78.1797890130865;
        Mon, 21 Dec 2026 13:55:30 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm2792788d50.21.2026.12.21.13.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:55:30 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
In-Reply-To: <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 21:55:29 -0000
Message-ID: <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: -lmVW4_uGO5yjEkPoEUBuusZXMD38k7L
X-Proofpoint-ORIG-GUID: -lmVW4_uGO5yjEkPoEUBuusZXMD38k7L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX+WJLTjJAGemp
 Tu37cVWgHv0XAV5BpLmh3IGdQnzsMzMicYlG3CZ4cpw+NsnkY939LaxFkOFKPycRIrGL9Ef0vKZ
 KkOSTCF5Y2s8ZDhYRsm6l3ZbB18Zq1Q=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b29a054 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6jbKIeu7AAAA:8 a=_zQL6v7Nr3NmgDZf9GUA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX0eVVYd/NBKpe
 bY6ujQT6A7gJCFDHT8Tm1lXAbrd+Ic6JTmjULXQOC75BggQr8Spo8SRjeRJwakYImajLcsbWDtn
 BT6/15SH1yCDwUs+svrGgLK4H64CfODcwu8Y+OloLX3YhuXKbSCM6+gGWBfbsTexjEUNtoJNyes
 wSvQwlniyMJ2cLWb1MmBVJ86/LxslMn8ablVRMEyjlkY2au1IxRVwuPGjctOcjSaQLyLJepn+O1
 jVcKOK3XHj9IuQQ9FUCEJsPZlk0uhLH9913XNbitjl5KWyZUPrEeAis7TakP9xV4rhIvO8hbuCE
 vRM3wzsuNJsoa+muRbzH9Bm/WGny59LGD6bbORH433HO5QzIqXbjeNgll0v/WT7FowMVdUDFcTY
 Kw98ffDDGz1ZtzCSd9Pj+8wiCI3sYYEVTvQuT+4u+RiflVCZfk1+Ec2ZI+MDFoCFwo8UaPnOkZh
 yOzG8yji27VdkJ24ksg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054

On Mon, Dec 21, 2026 at 05:25:46PM +0530, Nihal Kumar Gupta wrote:
> I will move the sensor node under &i2c9 and also keep CCI use as an
> overlay path, similar to Kaanapali.

Sounds good, thanks.

> We did not hit the strong-pull issue in our testing. Could you share how
> you reproduced it?

It's just a stock Hawi MTP with the sensor on i2c9 at 1 MHz. It probes
and reads the chip ID fine, then the long register writes at stream on
start failing and s5kjn5 gives up on the init table [1]. With the
pinctrl patch and bias-pull-up = <2200> the same setup streams [2].

Were you running i2c9 at 1 MHz too, or was that on the CCI rework?

> w.r.t. MCLK2, this will be handled as part of the QUP i2c9 patch.
> The issue is that CAM_BIST_MCLK_CC only votes MMCX/MX today, but it also
> needs the CAMCC/TITAN_TOP vote, similar to Maili.

Great, that's what worked here as well. I'm happy to test the next
version on the MTP.

Tyler

[1] https://lava.infra.foundries.io/scheduler/job/731485#L2043
[2] https://lava.infra.foundries.io/scheduler/job/731486#L2069
