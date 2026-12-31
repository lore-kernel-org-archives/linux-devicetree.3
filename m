Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709899;
	b=fc5kHwznMvbdiyi+ssRGLjiZZISIsnt8YoiSFbFp1lK1M2+IkM9ImewlijpM4mmgddA8
	 Urj5QIeiGMCQSMBs8vt9ql8pcbp7pZg2Ex4YXj+1+o4vZsA0r810j+u2p8S01QVnk+gLQ
	 up3wP+W1rX8Wi7JrUMaq0zf5D9Vf837KRu/VPySea0+vEUbdc370v65qrfd08GjtQwRrr
	 SfVeRHw9WDLjJPY43aQcLEl5zVPWTxaHDw23xYn+LFaXTkkm3yGjFzDYAFBsQjr1DO9U5
	 8n13SIVhqxLvmrs5xYdAvK2kGYyY4w7FNEv81Wt46qcEZGyD/LzYiEOhoAUs9N1IexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
	b=fPoS1lLk23uaaSM/o2K2RE58WWU8isKf+fCZ6LmbxN7kKBXF6HM61M4p92KqH4gKQ+9P
	 Jw2vrgF1Uhn9VdTaZVBt6vguRmDEyLP3hG5M3/bohUiZUcWRmmES7LBiUIo4mrjc131MR
	 n3b01g8G7lcpmUxorZMR7HhihUdJ2DFSO8j0Rw32iKN6Lke/6lZqEOS/x6t93TeygmASX
	 dqaQ7OAyiD83xTEihBizcZoQRH1HyrCFRNDVSMc1PfzXg1ivSpr90TKjfCECm8yK645j5
	 WpNaNKIp+qVIm4VEqltikpywND+qcnJ4jI57Kz/2ajB8H2Qav1xqimmQf3I4IrTuddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTedzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmcw2akQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A63606A68A
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A63606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTedzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmcw2akQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VpkV1358305
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=; b=NKTedzHx8Uafwhol
	gOGDzUUBRjs8ojkkHem1H53Hqy+RuPkFdXWATAMufN7PqrJDcWDuRRHYr/6s1UXD
	3YPPQT5GrVqimLCFnZt2EvKjcmAExktmiFxpsPLIsF00HYKuUyXjmPR9YApTf4xY
	tFKszC0a4OWmMps3KK8dEHUzDUBPQDLWrvNe41bUkzNRxNcWaUmULkLzBCuCaljW
	Vffdmny/UgSEAQ3Xmu0MKGPzlIyLZgOoOjjGtZHZtPR4GJy+EtGMZqj790x/QnZk
	leOUCOqrxxJdlrE8iW9eIw0be/rZnhqr5pe53uvwp0AgRm00zWTjWn21YpOC0MXS
	/Rn0bA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kh5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so4798556a91.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709896; x=1799314696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
        b=fmcw2akQ9mswjIO3k6a1QT9fkLqDFdvMg+6/eVh6FnX3gGuolK7WAHKvLzZwSUtOtf
         rPXH07CZG/sHUFuLgTZ+SEIfZ2+qU84/SmnUnsyX9E3LnAU5BseCNFDNpQ0Wd93aI/G8
         ZWrui6KTMqExKmG4MXz5FsWafqksSEHRCKZE6YkHUs/6SPcCixwbDD7SFJF51X+nxkGx
         q8qwQ9Wd2QGnW8bATYIjougFws6xei1BdoBmWmnRhyLwKH5UsISIyrG0Khglfh0hAtJD
         twRPUzTSJMtgqn8MlN16+G7tOyFKm3I0SDytbkoPiukCH5CFmg5lSYxcNFTsUA61FtbI
         lViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709896; x=1799314696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
        b=2wtjBrDRX5S1LN84zyMvYNDBVpgOmBZSWHX9nkkvZWw0QgKs5qE4UEKpjd1fKZ7tP3
         ZLBytTei4B+bQNNdHSBSxrU+jd/58F+Lm+lgL75cNA0z1ppAx1KxIfNca5l4qGXM04T9
         Fv+8C8VsXX+wzS04aoYXgY68guB6aCk/HqEZ5Acxt6vzNNcxYxT82xoYcn/LgvX04syF
         JvA3B+4ZW7cIhGeAdswogs7UKrqv3/m1jkY8VxilHMTmrb+YzwUExq65aSKNeZAolfH2
         N8HEzL1N1wGgkTgSHz+DLU6Px9oZRo6WtrbcvcpavMPNLVfx3WiaChuvuHrDPfEGm6Zx
         zuFg==
X-Forwarded-Encrypted: i=1; AL+hErFFoAlMvVl594tDKz39xsjUBVNunJmzUFT2uTfi4jWd5iqcbLE+vIWingAtud5uWJiUcntNxJH0h6S8@vger.kernel.org
X-Gm-Message-State: AB4q+uF7aj7WquD3yUp12RNDWJWtthDt8IcGkhfxuDOS3lmP6xilaOkL
	KvLKSZTxbDo65WE5MfbO4LWldASiqaATvBFiXRx7nYsqRiXwb6h8//su1iPrO4ztAvWfslMaw84
	D98VZWPJ8rdrUrX7PkaXhW4ooAeIrnMWAMXH4GtLsp8wEgWWl0y2ePZCJbF0vFgHA
X-Gm-Gg: AZFdTZfj9YZG9gtjRkMokb9z9V+Bbtb/Touil59rHjKCaaFKvdYGUZ1Lqx5nR391/vn
	74hDPk7NJ+RIhBFLHzGFFS/sDY5eojWpblYp2WbwPEmUA05cjR3B+jXpqZ9ldym2uH5TtUYoYQD
	GFgSwsJU7jAocrTj+tUOrecvC8xtO66tqRKJkSiAf9obdR8k04+aoK8HZ57eNtdhlw8wio4PdFm
	ZTcqQtvnb24Lv60+c6o/su+9qs69Ek2AcTemecyZ4uFECVHnbpA+Uy2LrO0awvQkIRF2znXxtI4
	m3K6aTKOdxkbz3DMDZ2pZP/hamomxJ5mTVpCcCNbgv6NMNj3PWbQXbq81ji9gBnAdI704q6GhZl
	nAtPR+XLm/4n6DFz6pdgTIGF/EUCRjGd7ppsGu3nrI30WVvDeQ5GgyVvjNTeZLYy0XKxnY5KQlo
	mG5Qc=
X-Received: by 2002:a17:90b:1c08:b0:3bb:72e7:efaf with SMTP id 98e67ed59e1d1-3bbbbbcb9camr22686749a91.66.1798709896434;
        Thu, 31 Dec 2026 01:38:16 -0800 (PST)
X-Received: by 2002:a17:90b:1c08:b0:3bb:72e7:efaf with SMTP id 98e67ed59e1d1-3bbbbbcb9camr22686729a91.66.1798709895962;
        Thu, 31 Dec 2026 01:38:15 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:15 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:32 +0530
Subject: [PATCH v3 02/10] iio: adc: qcom-adc5-gen3: Explicitly assign enum
 values used in hardware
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
Message-Id: <20261231-pmic5_gen4_adc-v3-2-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1103;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=OeUK1LlAVHR+3dWtPipLhOdiDli8ETGZqQ9NaC67ymE=;
 b=jSkiMBhAuuIRKZUyqpj1dk8+xuqvzKzuxPafO0bj06Ibsk4I37+iK4jMNFT27aG6PvhNdKYMp
 WSgmp0N9WwKByE1dTXyc0jFpw4Bl+LKccZV9KmHYcJGWFuynYjqeAyR
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: MO7c5XCWQpvcg8nwQMrm5fWgJPyRj4n8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX5cITnFtY/DiX
 kxZ5/BWfwR1+25YWT4bEI23BGskEQCZsgjkNaCDkJfuB9IAACga65q8jUKOwMvSb8H8F9wjCwiZ
 6F9JsfvSUSt6PCyWGxsc51zGNeV0wcI=
X-Proofpoint-ORIG-GUID: MO7c5XCWQpvcg8nwQMrm5fWgJPyRj4n8
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b362289 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=se6siFrRNr6BEeX4t94A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXzKLpkmidKJN+
 VUwd1SgBTDcvzmBf/1FrRP+wzVjNf9jMpa0V/gbUnrBqW4QK2kgOqsM5+HssVIxs5wyFUVhqZab
 ceQqKLjdysP+5BENi4Fu2qKemxAaxTCxTZ2ji7AZiz5n1oiaSyaAwUjRbQGV3ZVm9QJZIviJtM6
 sSlzCS1y3I12sYyWhPtaLH21S+HI/7lNrygz9U4Prx2XC5197A8fIllShltHPFiIE1O/l8z3HB0
 xO9vuUHLz0rLjOmAs5Uv30RS38PnhrI7RhnFNtMnkHkzM4TXU3GM0UWhiYjGjrvswiKGwukMck5
 rS91GJaW8uGmYzdSYrznJnwi5cHhpedD1FP1OBzpPFFw9oe72w8Uac7n5k6F0myHO7ur+EVfyeE
 YlGmCXunjw7MCsMNT7NejEQN0OwtFjpvefBxmSA4EzCWaiCH5oIaTo7Seakc1zBA+p2GH0+r3VG
 4snzJC983cblAxG+YIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Give explicit assignments for enum values meant to be written into hardware
registers to avoid errors due to later additions in the middle of the
enums.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index b3e2c2f50e8f..ec7238e93396 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -104,16 +104,16 @@
 
 enum adc5_cal_method {
 	ADC5_NO_CAL = 0,
-	ADC5_RATIOMETRIC_CAL,
-	ADC5_ABSOLUTE_CAL,
+	ADC5_RATIOMETRIC_CAL = 1,
+	ADC5_ABSOLUTE_CAL = 2,
 };
 
 enum adc5_time_select {
 	MEAS_INT_DISABLE = 0,
-	MEAS_INT_IMMEDIATE,
-	MEAS_INT_50MS,
-	MEAS_INT_100MS,
-	MEAS_INT_1S,
+	MEAS_INT_IMMEDIATE = 1,
+	MEAS_INT_50MS = 2,
+	MEAS_INT_100MS = 3,
+	MEAS_INT_1S = 4,
 	MEAS_INT_NONE,
 };
 

-- 
2.43.0

