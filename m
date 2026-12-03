Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279868;
	b=PhqM+eAY1Odvkwi7qEmIhWnbRJKQ6K6PC8/YmCwLJqb+lYRZtPLEOHH71K7H1QNq0jgQ
	 dsHHiLNKTQjJ7am9SqIuwbUqwc546oNLZJvHBJTWX4b7q5OW0eimeEStRKbOlv7Ls7Qan
	 g8en5JPHd7/S97K1xjwORLcgorzgRsDy+zyaQhiOeLdGxGHu2XJZh4vw1Zd7E0gwLTk3e
	 SOsGNknriVkbDblQoNoXQIMxiWVaXZy244P+VZRQfb5rVBHfMC3zTvFUNIr29F58abTZB
	 1Mj6zCrCObJJQAR0RNFVm+d02hTb8+OKkjNmml2lIt3drIM0c6RISsyV6cSvW3yunrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=;
	b=eXnBBVBnugA368/DYTsGegN+/pws8B8dX0TJ8ejcS4T+k+M9xN844DkDt9XkADRSg6bK
	 X/LVkZKM7vci6cVkpsIegkX7aNl2E56jHRjm0HQnO68beOF5ObDLwnvWT6RpdrpSY2iXV
	 Xn1AwR4RZqCNdnZ+UlkSfKo0G9W3PAaAY+9OhdpmvuMQIyHQsKL/uT9IdmtiOcP55vMkg
	 5654uIgR9GjyNofXS67WFQ/cvNIgiuYQeyTv4SAFt7pbAruFCwLJ7lNNSSqzjT9pOzchB
	 z3b8ccF9Ou69VnpOcZCIUyqy/NgsSDHmUzh1MtAJ6nipl1k5t1ngTcehsCmVlwOOAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6IpxymK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cn3mqy0C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96807606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96807606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6IpxymK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cn3mqy0C
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3364bC2727186
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 06:37:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=; b=N6IpxymKH0cWr4l7
	knllSeTjywmVu/EBPrScRYBNrlo+xWN3ZmBj3gfZznDnntYYxw6cQzVoa7YE2AYz
	lhsQkgxKZuKFZ7fq/Wqw66KbabJp8Rt+KG+oJHK+7nbcwOYa1q1aG+4n5xPZiw8Y
	WdL2k9YX9eI2RhpVJEL5Bo3en4uWhunT/wo/1/tH50V01X/XoGZKuYZTgcBHiU5I
	8ck9lrLx9Oopuanyvxv7ZzmOzdW/CAapV20shVOlt7GSVyiOpnG/KGbmuynzy9r/
	9E0Xgib42ZeC2PFmGkRt3BzYbBI9gV+ZiGBHFSsBRSJYvRMq4JDTIho1kN16afry
	7qaZ0Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyutu3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:37:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso16981628eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279866; x=1796884666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=;
        b=Cn3mqy0Cy6HKrLb2tqin5KUkXwWfiwSArEUc8bRdUtpYmSGUbz10mOylkQNVIwMonC
         p+UgI1cLN0CkEmlj/XCLsVkmrg6pQRfJCQJPsCalzJeGroKc3da0qf+y5myUJgY7qOOJ
         5z9wv7YXTx0y+A3J2Lk1xs9tClitgqDPnbY1itBqN6xIvQ/7NYwGF7rp6sXzT3jV4jFb
         DYUXKO5qehVOyoY4yqdkOSKQW8+yTQrvBwAtGKnqfp/lKqoF2eER7lJY487+v2XWzYSQ
         6MtWXmDfDH2BdMBrM0yfhSbF/zAg8Fvkn8m65tqM6MyoTxEEJIE4El1tmMNbUtOD6oLU
         Jz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279866; x=1796884666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=;
        b=KYb9YQQ95gf+E95mjoupRvEPoU6gFk3FnnJ7mWProixGlwtpGuq6iBLh7RD/ZtA/cQ
         XDMqNUdrZ7WwcsBZJShm5l4oloC0v76imxAHjg5tOhbxGdtWLVGZW7neBOPuOZFYwWYh
         CPdh6IQUM5+WH+4xuvEbGQqgzDYbNtbBvalYSVUeOggZts3tVQ6R2wMvRw7sKbvjsdA0
         1MT6Xe7I5a8cwk8aqQXeVKCIBAbvRK9g3h3/63Pkgyo7IR0gpt2ln12RPZNZbPHg96Tm
         4jWrJ9RTPSYxhm3WL/A/vN16SYBE6BoHXKvfygTRTHZVh7SrNU1FZZtUHKa0+jSW43sH
         qPvw==
X-Forwarded-Encrypted: i=1; AL+hErHubM/B/TpZsPf+AhmCXFXD+4UdGj/jt8QV8mEG6FjIakK2BQhSJIQF+YkNlctEo4T9Mh65G9BWQw9Y@vger.kernel.org
X-Gm-Message-State: APuU4Z88LWomkBjy+Sx2NXpDrnobHOZI7r8C5CH2UihF4raP4dt1NdfX
	KXmabWQtCt1MlRwG5ZSFbwZYO8ZWCpWvuade5V/IP7povcObF42xV5uX5iNu9LFA9gljD3H+iPS
	QovYQeftXFCeSgY79MuRMdAMZeErcJI8G2jXc3uhbAK0n9GxcBO5SHjfeCvfHoovM
X-Gm-Gg: AZFdTZdcPeakqhcFdLGyHtLPIHeAabcylsN+lj8+nClF0M9SBO9xJMp8ETuuIXCv5uN
	ks8EEj3X9OIwT4g6fWRruyyQvVspjXyzNkFjEpOiexLcF4BGF+j9QIehhumljECvLyXAJKzdsGH
	g4/gBthU6J5qXvOIFMjuCit+Yg9Cq1Wvyd+XRKOOQN2Oz29MiVbRyc674mgI19Y1tC9zEC3IRrp
	fUSeUSg4bwARXZ/zwTnGL8jKOnnrYS+iQwenJUv35NnPzHEJv8n6KU0tmyywPri73kNRbNjjQ+F
	2lnQmd5YgV8AiSRtwuzJuao+61aon2LZgoWiYcHZ3m8ED8vaf7kIeGl2m+T13+SQvXO1iuosTVn
	hYjALEG9owDp0YVMkLqrrsZOzJ1kw5neIgFfQe9IHbrV0StzSLd89K/PnkEkN7yismRPvz4xQhO
	9oZsT44Ks9JqUnRL33jFqERGKkfYcwLQTjL6iMVwnU2HWAUiZKkzAfus7HK/DaEo+nYUh8ljCek
	xyejpOrV+8r
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37980753eec.6.1796279865421;
        Wed, 02 Dec 2026 22:37:45 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37980732eec.6.1796279864889;
        Wed, 02 Dec 2026 22:37:44 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:44 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:21 +0530
Subject: [PATCH 4/4] arm64: dts: qcom: ipq9650: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-4-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: LEzBJpe1-pEwjBpsC6cAPKa0OxK-b1M-
X-Proofpoint-ORIG-GUID: LEzBJpe1-pEwjBpsC6cAPKa0OxK-b1M-
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b110e3a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX3Dj3MasIVyWc
 B5E/DOCYhZqQvlIm+y4d+/3/PAQjW7iM/u2eW1uVgdgpHVknCpe1P05v3bM8tuicqx8tGt3O8DF
 UCxVWeyOxsChsdJLV/xtt3021tM/wNI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX47fH8kfmZPM/
 eOKt/z5EtfO37n9wcNbNch4w5TnBu7nUxRB5stb9K9TD9kdsyo/ndh5K6VkpojpnjSpmphzdYZL
 YZrVe4arBf/qjK1vo75d8ng1xoYMr5BgWPI5ADkza9IpFgM23CUYbv/Yu39T4X3vAl7Lbcnq4yS
 GxHlCsgbHs5MW5IKEvFfmRMFfRl77+8knDMQDrDU8HHNrGGnAYMhO0/E5Z9GDk/xhPlDCEYVxCf
 MQA8v9gw9YnhCNU/8bNJxUFkj5/HuqSa1Ea9/3chUGCSv1PzV4d6rVhfXX8iayWJ03fWQgJr8BV
 hyk/ccAOnS52lR9+x54a0MfTQ72wCXsW7+bJV3FrNeQQg8L6G/pdHMP9pvlhS9zO0S1txdZMg4Q
 FvGkE78kew1s0kKFg/9A5eJK+GBc1K2mK5/9lRqFIKs0+YOM75KNqX9VYKETRalS9LPg7EwWPGf
 nc95gFgI8jAMCJUwaQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq9650.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq9650.dtsi b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
index 9ace638e43e2..19998812dcf2 100644
--- a/arch/arm64/boot/dts/qcom/ipq9650.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
@@ -428,6 +428,7 @@ sdhc: mmc@7804000 {
 			clock-names = "iface",
 				      "core",
 				      "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 			non-removable;
 
 			status = "disabled";

-- 
2.34.1

