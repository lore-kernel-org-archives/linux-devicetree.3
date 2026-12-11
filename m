Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997459;
	b=lREyHIO98AZ0XLp/CEfnwVeaMdAh5U+1nglph/e7vgsi4wrkPzpJVTsfuLvLb0GQOpE+
	 9mrFNzkzocVJn1vaHUu1WgDp50ooO0kl9DKgACySYm0CmPknIxC8VRjEz5lHFnrmp4GBm
	 mfhQ+T5crgSxIBAbESs21PDje9FZKZG4L85mtNN5/bf6W3MrrmJPdLs5aURgVIaJDA/r0
	 mvNglrQ4O+mgSLSApve6IAMHk7JxE7Witrb/lVVazjNOZaSL4G7wFqvnPucpXDqvKHqM0
	 obgQKZJo+2B1o0S4Mqvenilfe0OBWYmSDDswDHENObi6d9RhJX8K9/wiNxhK3AyKbEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
	b=MSN+ZiME3qmKwaeusI2B2kxdq77UZkvwqtPy/TjU0sPF1h82OiJBOacbeRmaqWBETpEz
	 9N1A8L3Ssf1IjrAT6/YmGs+bK5v2/q3wBS8W2i19hLDf4IrueQeb4tGW2QwZzYBoX9vUj
	 CGzSVIbeHYk8o3ncCir53pZagzw0Q//u+9ebtTtxl/7qj921jXPKTYAdDrTZYnvG5BSMc
	 3txoF7pJuGMZa/DEQEy0BmyzmHRECtr0BaAwLDNNN82LW+H5y1ocX0snS8mHhpEwjEV0F
	 3AVMH4TRer99yr1ul1d7UfU4ccXihysJcJs9oVeh5cDS5ZxDozLxpdfK/urc/oRWEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejoumA5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE+XWOlD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27388606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27388606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejoumA5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE+XWOlD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBQs2380282
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dd4iAQ+fUxo
	29qxVo2yCyYQpMRRMELZBwthaBW61Imw=; b=ejoumA5f50oSLOUZvICvvxSXERe
	jKj/5+RcoawhdLLw9YQWmbJmnns5izMx4txTCYln3CS/jZ/5fmmALp9RP+ZzmQvQ
	UtWCsZ3r7+YQ9xctIeCYSkV9U8IDo5xqBFjaoBqGqcaAEYBM/NDpDFTTRO+eVI+W
	Lhjt446hy8di6ekrwuRKmyWE2DWWaZ7ehp4QCS41cG/kDqXgajVxGn4nCWbhJXet
	feV1o+s91HqC5gJs5vlZ1GMU14TsjC4SJtaBFYP4JQwaSvC1v3v1XiYewtlJjc5R
	H8hIJkOTMPXT+WVd0pcuNW8jXn2IaE4erVNKkzDWHzoo+rFnKmv4WNaJ5iw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbamq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso8614085ad.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997458; x=1797602258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
        b=TE+XWOlDxgwHdeMCDH+etRhF9UO3b8R8+0BnwHHGnSMHfCSeGhrHqqJnVhgS7HIbYe
         EjUBJlR4DZsH53mgl4Mu4OjlCalXeHPdA292cfu+Ox9T+WV5GDHGX8bKSE4UXL2+vCXd
         CpReHCD1MckOB3j+CrHeSz3vASP+iIuxRIDQRprXUWC5E2lGzoQoD8RPokOgCq7XNBEt
         qpuIghTN4siUTma9PwkOt2CePmzhrA26mIF/gGwRlFSB3x2Z2x2GT80AzyF9HYC4ZPoR
         M59DyNXiQs5xXWLccnjiuyix3AIOQiguiDRRRtfwOyM/G5Pryw43wEBGz5ksEO+WCqWd
         y2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997458; x=1797602258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
        b=E39AT2XcebjT4ihTfMZnbvGo4GA3PD2sezOgdTo6pZzAOc0Ar2dyDToHdxHTWGXG4M
         OTfSF2tIcww48da6K+XnxCrmiMssaqxaABavSW1aEEyJ/jVvNs0wUE/69vKdGTF71V3s
         XjCgdwQ2Cnj8HHLE19Cj0qJoVe+Q4VHfBU3DoaBHnuRGZTmQIK5TNvMLf3K73IO6/oM5
         GV89VJoX8z90PaelhR8HW3culzuOoPOrFMlsbeE55rj/+l9NMXeXlCofg1DTtXWBRgSs
         ZCkUUT74y90kMRaYly4+BkufK8FQIEAs0xt7200C6mu28boV477NYxY8w3DGpkW7/Okz
         2Mlg==
X-Forwarded-Encrypted: i=1; AL+hErEeTSpbDkQhSTolnepkZsHmq4DIREDi2enh78Jxdd6tg8JqCmjr0CiwxOEAMuyc9/4kagJ7R0SYaiXC@vger.kernel.org
X-Gm-Message-State: AB4q+uHHOsxTPtOn9VNadJqEctmatUQgKpREkQzvKi+4GVFmiYMzHqfY
	31Llt1fG3+lAaV+MeJcXn9DXyQhnOilR8T0arNb9wHltYu1JWpO7+py62btLKA36mUJWuCQodCT
	2EMov35W5rShxrm5cfEcfTWciE2FOcruAW7qfpaLUSL2bIRpi/3m838rs5+fJ9AKz
X-Gm-Gg: AZFdTZcMDLydgKYb9cCmiZkqct8EsKapaKGFj4KxJ5EszNjKnCWpglhihNB7HnWh8gv
	ulLUBk+u8kykrBqiHd8wbaom8tPqxe9VsAGQtkuH0+0GP41XNEq2l72rhc3DxI5JeN4UabZWdpf
	HXLYrqU2y/vhyC/XDzXNsfx7TT2LANaDoQI963GmoTyfJ+WVU7OZxRC6EB5QBfxP9FYWX61gTKc
	wP8Gt9A1eEewLyfx94WiSZuYo+x67vyBqtXCWos6CIxa5HcCbtvmI2+iW7wTrt4/GQAgJhoD2Rf
	gcgJiAB+PewpIJcGt+3bHMgCdJRJIQEuGe7q8EAH7dptpMMFXWZ2obnTmVVkMZYMr2THkQ6VAqx
	dz93lP5mXUfegJsXOQRg47xcZu+ja4Y0tynNS73MFC+UiULrZWof136LFTkNpWUCoTKdOBjHPte
	Ry08wE5Zpz8x5rka9aYCIVMM9gQICuJNSijsdXxmY++nJqjlMH3hU9aciD
X-Received: by 2002:a17:902:fc85:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f47b8fc7a6mr25405015ad.32.1796997457712;
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f47b8fc7a6mr25404755ad.32.1796997457179;
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b720asm19461945ad.72.2026.12.11.05.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Fri, 11 Dec 2026 19:27:29 +0530
Message-ID: <20261211135729.1188667-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-defiant-brawny-spider-beb36c@quoll>
References: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com> <20261210-defiant-brawny-spider-beb36c@quoll>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+smDU2kYRz0Y
 hm51mgY+DNOAljCybsNus7S3htLDYtqMPUz2Lc+h2EMz2veF7C73Iha3C250DyCxYFCNWwGvLzd
 T1dwl1oOHibeJtMB5dNWP2Ie2X5b634=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+qHoqtJV1CIe
 5SwCGGDs0fz65/44Emnh2dRfgIz4KHiJ4z47zUBlVhCW5iRHm7GGqdYS0ZYCXHgML+hff1exEkr
 ye8jZ4SmFI9SYf5ggJU/YQIuyk5tUzBbsGcwKvktkthEMJyGEgRvBNonnswA3WMqKpuL8BLdReL
 zsIvKFkuk/HRKKnhK2UgkEIVhmvgEE1TiNaTBKs9r/grkNc/cS8T82ruXXwTLcGV/pZb1WJPMey
 8dqqL847mwkJPm3bpVIq43UMwvGoa2TYlTUw7ssE5Q5E76AdULKE2oxXCCaE6rGUcuS5tKoDWwg
 91TaxZhgYD9N/0QehFB86Ovgq/6yjffIgACz1Qca/t9JfTGTbPkeGkh9Q0nu1OjE/Ic6ILXs8Zd
 zN8WXkGGdj98M7+U/+U2Y3u10wZlvi61OyaUl3Zp7pWq0cQqZkyxK4m2wPCv9T6+zwF5ApVQx6I
 tX+7kFsgyb63G1lhojA==
X-Proofpoint-ORIG-GUID: XVGX8TkLWBPzMKCWplLhdYHQGvnozjIt
X-Proofpoint-GUID: XVGX8TkLWBPzMKCWplLhdYHQGvnozjIt
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0152 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=A4BPEwViHqwh3FuhVAoA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On Thu, Dec 10, 2026 at 09:25:12AM +0100, Krzysztof Kozlowski wrote:
> Your commit msg from I2C was easier to understand. You speak here only
> about Seca, but this is not exactly Seca but some specific model of that
> SoC with different firmware.
>
> Just use the description from I2C patch.

Done in v4, which uses the description from the I2C patch:
https://lore.kernel.org/r/89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com

Yadu
