Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260349;
	b=T3U9j8t3Igeljmd/XKR1Kd/tXcOEwC68gbgV5Xm9B9Ap78u8S1Dk/DN8lWIO8Bo/cMfi
	 eJq1Nz4zIKeYLT3sHYLj2h1oy4Ns/L6j/cOkWXP1ewOSZ/BXGp6prLL7TvI00m+b2KDNg
	 yRKqu7v+XuYTc03TbcI/akKKk3AjrAlTQGDWHSkDO0ut8H7rhJK/5/2EJBATOkiO+FRw3
	 boKOYhWkzm0NZLovYOC1hsmhc+I4wJNVcb5L6BvFndV5tY+o6+ji+vlv/o8a4YKVQsfLc
	 YRq0IupiyRZIh2QcDBLjpF6pYJsrDnw6JqXBihnh/+TT5WVB1FYrNzmGKpdKqa8jp/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
	b=3K44G5dux8po+wT/KJQtcUqmNlusbWmMfuSUcAfwjUl3RU+t0KfvAanHrnPv8tCw68Yg
	 9Jl0UHXhx06K9yBMfLJKhFr613CvGCtR2chEilLOVjLDdDI62qtEJ+98jefGlUqnRajdm
	 yRXF7uPnl2Q0Wzu9QyRIv3cZpdMEct+RNg+BF3LGQH6vbf2n2Ytj5LJSxWgt99Wn5tnmE
	 zW9c7qR8eEbcHrU7wNWRXgf7HIXmY6ZtutmLmOvKCfmA+IboKzzZNNS4YdYcLFDmEZKYh
	 UbXj1cLSXUxPGGieDs1R134i2DfuiM7gsmTnVdF1H1LFlqpk9HRgTgquIg7tg/RmiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdmeFafw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DFB606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2DFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdmeFafw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjshE2324300
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=; b=gZOnhqAlIzDyqO3i
	qmN1gOXcj+gCUhPnujifealJCuzcRiS6WlCd+ILiqJBz/KgJ5oMI+3ywslpLpst8
	8b2RTgtwKWKaVR0y79Snp3OGrFOUdlXK8joHywEeLZz1SHIXoBYwyP8+c8Rs5zJy
	IpO9qwo4CL9ldSLssOHGC4RoGl2hvxNitrga47zyTBlFtDHS3FLRSvPq/h6/fQkj
	9jwtWm93Yl+RZkrerUmkHoaoGmF5jJRWYubudPNZRumYxzRFdaupoJg+K1YVhOk8
	HhM796fNEvzmkMmQkaWeokX0g8EJ5kiMMLuofaln0o1GAUUGduLDUtL1XGaL151h
	fLdPYA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1gkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4161204a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260347; x=1797865147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=CdmeFafwZZm8w2+Egh3Y9UGfetCMtooS17z2oc87NgzqRjdqQ7iZWQKvDfdsnB7RaC
         79qsEIRKiFRLKhh/8XVf0D+3Vo4dTyzJKA0mO4YURrVYxrkGTXDsBbny3XmuViBAt6MM
         +CdjqB5AKstdxTLH1WFEg8RW1M7abcdOw38kY2rjxEqGlqFdbwmk+02IToyzxeI5vMd1
         YxchRPQMauaRTEsIUPrHFCKOHMU9mOLwvwYgekuJNsqz+3T4S/Hx/bkWVl2uCoRmzguj
         EeNVYMFwI0SWF5sdSUFAQUpINvUr1TyLOxjkKVrrNY93SqStu1MNhNUE4HxtfwmlOXWQ
         xkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260347; x=1797865147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=AM5c6hPE6cHoMmWenaDtqQom9O1GX4mWB/Arint3XG1T+r+Zkujk+yDz1TiG6xu2CJ
         JlAX91EpLeHbQg8uMJ6rVOTsaxm4GhYeNHE+E9s2OINY3iFAmIQO0NpXGkzoChpze5xv
         xhNJ3+/jDgOpNkgT5hBqn3m8z0eINJhFZtRdOrVy/uuf3Drq+hvtia8ayOF4P91qGTag
         02MkJ0ucbQmuKADtn2HeanEi+dxQD6vMIBRqgwxKhgWf4FzjEOhOIyLCStt2HVyThytz
         ivlNknHKR5T2oiIyATlf0lyRozEkzRBhyhia4wFvAy5PpVKzZDBDPrYzCFTRrB8iQ7GZ
         c/SQ==
X-Forwarded-Encrypted: i=1; AL+hErFDprNpKQIMQnKNljbbHrzhzAqMh3/CEdfhgvV9BtUahEYJIJwuzcr45SLUt007ruvw4+iY2sRkM2Hr@vger.kernel.org
X-Gm-Message-State: AB4q+uEii3etrD0wVqWbvR8QqGPyVeub2OKV2PF20NEy7/8VTB+kYAxr
	zdlmG7tY0yngX+4+nRCZtzjaHov25CIfIiwExGjqpsW48GO6R4yckK82sFZkjsQxJmKn3jcdE7W
	JaO/+UAGbC17Jzly8+4yr0NfsMBBT+pVfpGI1K7dPlOaPvZZS2tGz8tdQvZAFLNQc
X-Gm-Gg: AZFdTZcpuramQctM/XPW4hZk3dbA+eNcpIxjXgyqq2dT9hK+rM+0JI80qc3cySZyVXP
	8CR+05RN3/J+zDGf4usUIhVdz9x9yRKPC9elK4ZUA82XhFsslSibNKCvcHnUmCIuCxHPhiDOdXq
	awuXhVaOlUHZJWN8KyHV+QR38uRDLUdEw1Vsu3/fIP5YJLU8w2CkxAc6FXoB9Uwdq5C0aHCR6Hl
	mzJHncnryVMsTcsXcDHEUxKIgQbc5hwjAdtDtctZsFPSpmDrl+yY1H4ytXvwJtc1R7lSIkDGaUc
	1RduYC9lNkO89DUfUDlKrNKdfc0yaXDL8xMyEsshKBFk6FUgDl0Q7dAspnql/xbJWP6zpTFJtrF
	D6KpogDc4tR+0jTtUUgApqYfh8IqeTCDPGwz1nKR+NNEYnsJWBcKHnkxJuj12IwT0umcBUmM6o6
	f1RAwSBU1a55gL/7GfzIwXKOm43QrM/7xw
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480805a91.19.1797260347243;
        Mon, 14 Dec 2026 06:59:07 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480750a91.19.1797260346641;
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:34 +0800
Subject: [PATCH v6 6/6] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260237; l=3174;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=nh6GyddSlATafxq4IRZM1X2fNmNER204oAx4kxmBwhw=;
 b=2s0aNqfIYIBR6NlrRSrcoboTSVfHUDJoG1ARoD07FK8I6epBxGRpo7xXoZEKmOPGB290C1J7i
 9+KhyuweLJsDYcrSf3wPB7wUruDZqIcVxyBDrf1Z9YRJj7pM4Q6/Iao
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-GUID: ZIWIFu9zQ0Vfh5zWybqDziS5-58HNxGY
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b20043c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=SOWVPGG40zWAznzFnVgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: ZIWIFu9zQ0Vfh5zWybqDziS5-58HNxGY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6ApORAMrmeBh
 kDWQZVpXP/Jv5r0wnBCMkeKDQzLr75S1UPaoHTZFfNNCo6xJGJcqFHbwKqu7cKehWHC71p6iUOm
 G2RwITMcCCYQbM9eKzaVe4qvXNpw8VOiP+4GERv+x7SiA9t+lnIBD79KEfw9pMr/JavP5o05BC5
 KyKBkYFjzgiVm1nodfBKeTSxV/e9RV0YRwD1YWwBxT6BiZo/HfmofQOA7dX/Z3NOm2SoM5N/lon
 aTXJ+JJvhhXiZT8awXMH8GWIOpKEYV+EwWzhLdUN/s8Ek4rbCZ3s85cKwzTbNPh8lwY7Blyv/S/
 JvO1nTmj/CV4/nk4BPftvvN4s1jDRE0WNNWqUnefVHbiNNfzhSlzdO3xaw1+juJZczO5t1e38dV
 NRbdXL+CqqqgdT9rFSgLYflcMxYCGEB/c/aMdXqN7vfLH4yWNfzLHKjNASXMNSnBqdlheEvs/si
 wtneudKlW604ktIoDxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxBi1YXfAAkZN
 e+0vCiFjyLmUfgzovkD4xkY402x78gDCJzX05/rB6B/Qqczz3VLvTpYwTwALvqp4aXy3uV/wRBP
 KWXJw8VqwmzHXJjXqRu6aAvE07qTprU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Add an MPAM MSC device node for each L2 cache. Each MSC is nested
directly under its L2 cache node so that the cache node is the MSC's
parent device and its CPU affinity is derived from that cache.

The L2 cache nodes are placed directly under the root node rather than
under their CPU nodes, to allow the MSC register region to be mapped:
CPU nodes do not provide an MMIO address space, so an MSC nested under
a CPU-parented cache node cannot be mapped.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 72 ++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..c57edbec4932 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -29,12 +29,6 @@ cpu0: cpu@0 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
-
-			l2_0: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu1: cpu@100 {
@@ -101,12 +95,6 @@ cpu6: cpu@10000 {
 			enable-method = "psci";
 			next-level-cache = <&l2_10000>;
 			#cooling-cells = <2>;
-
-			l2_10000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu7: cpu@10100 {
@@ -173,12 +161,6 @@ cpu12: cpu@20000 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_20000>;
 			#cooling-cells = <2>;
-
-			l2_20000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu13: cpu@20100 {
@@ -348,6 +330,60 @@ domain_ss3: domain-sleep-0 {
 		};
 	};
 
+	l2_0: cache@19870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x19870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x19870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_10000: cache@1a870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1a870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1a870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_20000: cache@1b870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1b870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1b870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
 	firmware: firmware {
 		scm {
 			compatible = "qcom,scm-nord",

-- 
2.34.1

