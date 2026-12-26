Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316459;
	b=Jh+R1kJOLORFUQ//bvoGkPk27eOAU5TdAnTR3Fk5bL2tUDIk1onXAzBE0/bKK94L/Lsh
	 +Z/GH7QqAolPJV5QEUcz78gh1g+2g2/7tZYw26Uz7uYXiS6jOfjJykjfrZTE2rgm2qAay
	 Tidrb4ApqtMGbHuoKCgva8+Bv+noK8bs2uP0G0T8U9xsXjdg5yLw+Lpu0wrrRe8keWCIW
	 8iXOpl7Lg30ADOV+UAD6CsAnV4vDEG+ddMz7bh2MLFN81bnHRvkOGwXhF3w9yiN+KcXc7
	 L561tVXwR80zHAOyUBiH4VUJ5DA1w0Juqfxi4GVvWmRIy+Nvz+h1yUcM/NGaCHtfLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aL3/M/gHdx2b6OxBmoDZcWk6r8YP/c0ATf1H+TODljU=;
	b=lXSB24xgl+ZesK+QzL2v1iylnmWWjM2d6utNvr4sBGtYzpGqePBcOXmOSEohDOZUNV43
	 TTCWGGnXKootOLgy9IAIyXIsCJrRqMPH1dEBzZmLLQ1D9wWnBx7fXdt0ZzrWGDtswrrIs
	 q0aLSVu9SrMP7U5HGxFZKirf51gRx094JQj2UUNVFxu3smeGlvd/Rx0ZxA+WHL3qaeUjc
	 rILHm0keItbFZPvQyPbmmBZAbwXr6sIOBpXd6bdmp9W2PWdp4i9C4yXX4rpIk/rpWcpbG
	 ld0P04b2RKX8f9c37hwtAHvbaaAfxbEMjJ3CZPxUjR5y/6Qlu7YMSNTyXbp59lV33sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7ioRmVl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxKWtc8H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F385606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F385606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7ioRmVl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxKWtc8H
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGxI8d3046097
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:20:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aL3/M/gHdx2b6OxBmoDZcW
	k6r8YP/c0ATf1H+TODljU=; b=e7ioRmVlmnMuA14gAX6qxL3GSOsb+lq0UVN3OM
	yLrl1vWxvEV/euajKCdsDW7sYOgnJJyx+qr4uaQqvBFw+DljfzjLJYavTyhzq4Mx
	Pbh9/gna96x34/ZKd4C6+7d3W14qkQCWPk9KFFFAZ27gJd1qfsGHIthIcgfc9Awh
	Sw0KxEVrawi2mtJkm012grh0sVTP45sLvArP63OVPb/qi5KfDlzuatwCmitS1xDm
	5HebD1ay6TOjN5ySQLWcZj2aBOAGUOqPG1clphVUfA9BMGIXdLG/DKHj02QFI0T+
	KmA+f0SZcUSrBki1N0os/re8FbHXV8CnZk5/AyWJBLZrqLdQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh1c90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:20:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95446817e16so830581585a.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798316456; x=1798921256; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aL3/M/gHdx2b6OxBmoDZcWk6r8YP/c0ATf1H+TODljU=;
        b=GxKWtc8Hdo+jwSrqgqZkCJ0RBWD+nsL62NbhBkaiVYsso+GX6L7NcBvHcvxQ/y8ITv
         4EjhD3XHR5uYLsrl91zdfm94FMZoNH24BYm3r+2i4pZfGNmSRKEnK+sLEUtCKizqHuT8
         mu4A2KsHC4ig+Ph1V+cDvvmeJATV5JLMtdD1sNw+5rEb2G8k6/SrE9LHEw+kUf5L846P
         /xb+Az9WVdubOc2ZlcrPOjGQUI1/mRjpKM44yK9YXk0hSX8khhbg4ZWxq45oVllfLuZe
         3ZJaA06tGJd0fhihf3EE+dHead4Gj0qtmQbP+QgAL+cnwdb+Lyom7xrJblfQNe+3BGR4
         RsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316456; x=1798921256;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aL3/M/gHdx2b6OxBmoDZcWk6r8YP/c0ATf1H+TODljU=;
        b=szStPtvkpTNf6U4RYlH9QexSBCHTCCCI1oJP1KX3w6M4Pmd8RvRtUIKrsPq/97RuuL
         OsQeXK30VJg2zAC9KmduaHaH91pcWyMq5sHb22EoDqy9S9aGuJv496RiQLGdgA3aQPbi
         ZPRi4I8MMrSOq6Ri4EUpes/3ok5bRPEK5HKVxMk3BADEfca+VXvBRpmk2J+OeOZDW7gA
         9YV1MP65SUz8LZkyajz0s58SfmGxWW8JON4MZm8koQH8+3btsiXFgYcnxO8kzhWZHXHq
         TwuWZM8ORwSfsvTbnHnxp2YeWZgGNriGbmTLCk0yEvqQIKkwXijPyPBPQ7wQTxeb862v
         +Bsg==
X-Forwarded-Encrypted: i=1; AL+hErEOxGWsmXi9U3EiORbkIwzhrZc+e0DxXSwBXL6KtDSGaISWi0V6B2EuCPISGI0ZrCAkrOkDy3KBrD0X@vger.kernel.org
X-Gm-Message-State: AB4q+uHcRvT1nLjFSWDKpteNKzxdF0vG2RpVcwYZuaer5KbQxd+BuBTJ
	EUwHSVVj4vljJfn2JrP0zY+AVUszaBZD8LSnjwEk5/etfObICyb/WrC5ZiJfd+2LQyzLPJlaS8B
	JAkdE5DIK/MYa+/7lY/HEh1KNIR1ca6lBkLLeNLCKkfX2qDdMa1vHGS8yVifmEDCX
X-Gm-Gg: AZFdTZfxzZJtUT6iL0TxhcaFnxYcZEJj8MWGwNZ197lkbnUgTzFfIEzJ1wV/8X+uTuH
	zMIfyA1Zg7W8guJNl8Rpry9wPub7h+qCfDQRQhagaIUxbaeeTQMKjar4PpQIw3WNRLDn8A9DmMO
	DNAd8qcZY2I6DTy9kxn7HFw5YLiIas/mRvky9P3e84QMM+VSW9rJzNcN463GdQVmSpzZAFmaeVg
	LJgyKwA3ZwfpwX+iphkMfTCpGBGO9jK+QXkLCju3r8G0fPDqZvYLu7QeI1INxMZId5iXkqheqXI
	4WG+7WmcxSw+oppYeYw4J+ExzfU3aWbxf59ewDclKd0Jife2iZ7NOOQpxIDyvv6V/phNR/I1Zz0
	4U1PSbUkf1ciM2unwfgKPTwp0PwM2B2L7X7D/jB0rhZic/yfffCHPOaKoFsjfIHHk5Ts8nEiJBS
	65Ldw351B9wia3pC5ggTQzbnJGI22UisKUF2pd0vyOcHREAWcSR5jFg0ERxllMzLmWirwsbyN7
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr2851101585a.18.1798316456500;
        Sat, 26 Dec 2026 12:20:56 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr2851097285a.18.1798316455766;
        Sat, 26 Dec 2026 12:20:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4287792e87.82.2026.12.26.12.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sdm660: enable the CDSP only with
 its firmware
Date: Sat, 26 Dec 2026 22:20:49 +0200
Message-Id: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKEhMGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3eKUXDMzA93klOIC3VRDY7Mkk7QkE3MTIyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgA0IrL6bwAAAA==
X-Change-ID: 20261224-sdm660-cdsp-e136b4fb4742
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Nickolay Goppen <setotau@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=703;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8pY5Y5hQyxNCZOlvlC5xedzItch1jQM9XOysM8Fn2GQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMCGiJvbJtk2WUfTVz/QgCJYXVpwft5C6VSu+5
 x73BQLD+oyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazAhogAKCRCLPIo+Aiko
 1Wq0CACxCE0REuYHRbvsCG+fP3qltF0C6IwiMMxo8t65KmpkSrr8BclZmDMS7MN5lsQQbUbjmZc
 dxNvB9QJd1QqCs3iF5LD3Km2grQlgMBfYAqRXo+TbMbDJxVZs0tzzlr1U6ofr6V7Gjaqs+/9qOJ
 s4/njrhFH5mk5i87kbTrSgvh8UC0BzrdnSl8hu6PkPoiSRwmpqlSRnw0dfu08nglqCijxIdFv0m
 +BFBOFWr9jJBxA/9gC7F4Ldvt8vHcwxoC9xdBqWaTvPJF21xyR8Hm42/y0R/KsAKnBsXVI2qXJ5
 9oYYJWqwIY5sYxwkPJoZBc1Sre5dXMU5fCKgTYmsB+3F/Lkw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX6Bdc6QB3bxdF
 QVyt903ddbHlXQLG2PoGEDWC3KQq3Wcci7WyU49ZIVMEzneQ7NoWrVSY3PYcjO6guZa6DsEZ/Co
 AkQsU+Q/+12viN+zn3tHqBGKrIX/ed2UICZ8NAuxgnlYej+ClOUG1kvdAPScBGPQSVTG2WN5PI1
 sdmAWVg+Sgv6D4VQPsElYkhcvBs/PNlGJxSKFFQ7b4v78ms8P02zGOwMIXYAoaLLkZaxzZvl/r5
 JSWJgfIylmWSFrzz99rqMNfDBoFEK+y/zJT9xXqPPst//EXSeG9wpiLztWACrVO9HgXg4VIUgEq
 GE69tnjHdvLQRvc3uYDCUPg3PbbYd76GIGCoc2SNH+4kORo5moDFAnJ8w7dByCGl4mgGiB0T5TJ
 B8BYiWzGJdIPhwYaNFJZyizFnWMv8dWnd9f0jpR+HTnEJqO8U/Sr6QEDq9aDzG7Kq7TjlMRVXXA
 tvSDGF53j9dXH2DMoxA==
X-Proofpoint-ORIG-GUID: tAgstNOyrXbPGt2nh6PW_-XiR4EuensN
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b3021a9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VNFOn4YI2lr-IsDVeaQA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX//lkDo2if2Fq
 KOjV2OYxdohCEj+77e7G0LSV80TN6WsP9TelRwSTZMD+8J0GFNrKBpDfkyOIdiRUg0QFYLHiAla
 r6bFXAXVrE3HI3s+59w0Rp8MgQ7qc+c=
X-Proofpoint-GUID: tAgstNOyrXbPGt2nh6PW_-XiR4EuensN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260081

The CDSP of SDM660 is enabled for every board without a firmware name,
so the kernel requests cdsp.mdt instead of the signed firmware of the
board. Disable it by default and enable it on the Inforce IFC6560 with
its firmware.

---
Dmitry Baryshkov (2):
      arm64: dts: qcom: sdm660: disable the CDSP by default
      arm64: dts: qcom: sda660-inforce-ifc6560: enable the CDSP

 arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts | 5 +++++
 arch/arm64/boot/dts/qcom/sdm660.dtsi                | 2 ++
 2 files changed, 7 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm660-cdsp-e136b4fb4742

Best regards,
--  
With best wishes
Dmitry

