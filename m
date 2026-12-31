Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709940;
	b=Fz5daj+wU6r2MfljZSho2BrS74rC4nnOXRr2C/THJCqnKuaImoJvFdGFsIuSV+Ty/QSy
	 ljCrO2ZZEccAI7p6mk4isWGgd8UQSv3FxwgloI+gG4r8njaRF8oSxnkiEQ+2ZYljt1aQs
	 jNctuxgtjm4cZ2l7wNUNm3+vDciDz9ggdqmcDOO1xJsHLPwX98ju/W/EKtvxjqyV4JViz
	 LI2knLWmDQNSFg/kMvHU70yRggeBDG4gIpxXR2rNAJSbanwVRYQtrDHlmayuHjDJ1da4n
	 utZSf7NVMMMin9qQ+CAsWHKza3AySRotK7HT0cLMCLhsMJY+Vc8ckhhCM0HmdASVU5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
	b=Mt/0Bz0TSJ0Oo1SDMpowzhkOa8jFVsMJOISsmrGiul5B6e6PiDrRoV46A2v08/xMqu3l
	 xX+HTUuGLOVDGkgOmodWaDc7Sxf7jGNkwPGrIr9bE8iCzqTuOBE5PQJlDiLkn2O+o/RwN
	 wjOZoc3xFCMnLceS8zmT62pql7+MqJ9x7pLes6SZq62gNT6e6iYMpFUJuBakc5PLbfPeq
	 7VvXVAisRWNoELM1DRJqyG1IIrou0jJnMBdNTbJzRPF++5ayaswVSbmXd4lWF0sYaNnqR
	 e2oCCxFuuDW5BhhwprNoxiU+YDilLkqO9EJkwc0hlqndb/escvt8iMWh2BdSNk+xyVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EBE606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EBE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V7vI494361
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=; b=f6r9FL60c7sZezua
	6ZwH1IzFlAYjuDdXF3qNazOAPLiKGP0rt5OHiZsCsjTDRfkmx1RnImn5Rh5f93Et
	j+KRdtAsr2xmvHiNokSTMK5R7mJip+WZ1nTST4BrriwNfrjfDQxrlCCq0Nem1hdq
	S6nxyVv9lW2dgDEWoy3dXXlofp2Hd/PekWyuyFgEiyYiaIuhxJ9BV3W+QVoi8DOr
	5qt7SkQX6WMymIzn/IddUErNpTF3X7Pg57E3gbfc5x0gYRTr+dCY5q60mvdnq5dO
	EwWzlzBK3ppHh5LUWFdCrNFM4I8Ys8ia9p2G8JcXq0HzQwyDBkxK/KyDdJSBiX6j
	Elwh7w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grwbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so8165030a91.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709939; x=1799314739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=Km9SxJHvZ5BHlKyZRaOrRXR6Db7ONISERZ2BW9PpnVlHmKI3y2zXRyzcYyda0gypYo
         RWmcKOSY+hEdj1y0DWvG4PMgKjbTxuuHpTSJHYla+NAWk0F2Sb58IciL/7mtZnvO4Y9g
         7UQMayThFgnum6dKtg6P+fh986iOWKMvZ32+GRIOUoxjKjfsa1c6vSzuTCBpfYgjI7MG
         EU3MHUYPlRFWZCzDnXBHJ4w3eET69J57bmMYJyf/Sy+EHHJLJU/vY2j2zSDdt+8cyTaI
         QtnZKdV4KmlCMU8/71PhynVI1jz+e6mKTWB4PiV3QkOl0pVR/SRmtc+jg3S//EZDBTw4
         c3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709939; x=1799314739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=nCJolvQ9uePSJpB9i2V3ZRhEDp+lL00IIPyULCsWA5EjwVgoxcl/8rz+6p4BvTGW3x
         2S592J/AaMVFY5R18xLaK4n3SaSo+/88YgGgZ2skmPIjguJVemYwiaVwGQCSZmZLRduz
         2s1JCP/vqRhVoQ6G8cGnPCFAUiz0LENrT0BVHqnKVdwQBGNKtopR24oPqBoRZkykJXjX
         t/foHXI7OfLJBgbZVpZjU4fFaj2y/wAJccTP9NJ+zS6bpHR/NdnVzepdN7LIKa1FajB4
         xCP/RSb6qzcVXm/MGE/+95bH1lUCWsDU82roWCRcv7EpDdL/FSFhdffRVDgxtCjlw/1r
         KzZA==
X-Forwarded-Encrypted: i=1; AL+hErHOJ1bfw6jm6xIgq3F/KM+3u6CdfkbL+g6DPXKBlvD9zkmvMJh7vF5aT9kYBsRrdb+uN716zI5YxadX@vger.kernel.org
X-Gm-Message-State: AB4q+uE6G0YllidiMKPkj1QmiJqlmQU19zyAjciHMd4iyceteyPyG09e
	RmUgsfyRKZSt/QLDO1hozn2bWz0OOnDPPnn549FtxiKj0v9SULd4QqGBH1SXrTGhAAXM9pRSDGi
	V8fOT8dkrvMuTU1v8XH0xlKkv/Tby18IoL/4eEhlsakRwkOCMBhcDs7Kk2m53bUqG
X-Gm-Gg: AZFdTZeYah+s/ZBLdvH/uPxKG7rJsAdpD2ol3IqlsEs8zsYU9Gc5R1LZp5StAXlwRmT
	1tfWYH20e1JMYK1dm08vgfc0syBx3fegzLRiyt/k+747k2gyLVw0f1ct/Osk4w67xRg5a4ONtx1
	8g533RTwFqkBPZp7+hps58cpHFqByABeioHDvaCg5I8qKvUP6my4l1WvHi+Ymlq08AbXJX9HeNN
	07T2Kbp9eaevvjAWxpIgKz+6sa+i2X8nD5982Cx35LpkkfyL8OOTWafjhE4hktclHPutW5sGdWv
	fbCzw/V3ZTKPJ1WMPHhgojXR8q5Ql/YOPInMWLvRiMQxiE9h87I2Bz4/T9u9s63Ih4QPNWzXNQL
	D+WiAbT61v4bOse7f14/acpFRToW8ODEdDV/oSzXmlwIBP+GoEs2EkLkPjqK3phKpXKGC1Hx1Lu
	1Ue3c=
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684487a91.8.1798709939085;
        Thu, 31 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684460a91.8.1798709938465;
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:38 +0530
Subject: [PATCH v3 08/10] iio: adc: qcom-spmi-adc5-gen3: Remove Gen3
 virtual channel macros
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
Message-Id: <20261231-pmic5_gen4_adc-v3-8-e0a9dd66e52a@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1334;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=Jl2m+axQ4qeIr5QhuC3w+W2HyNEwsn/BIkkk/jEDfvk=;
 b=tpAOogm2Uf9hwfjBncqeuthMUI2YtWc9ZkKZ7vqR9CoQNQISmiPkTDvrINZZNHHZuRwSE4UqH
 3/sdlMS5tyGDL8/yfZFg6IsI0S+8ZxACovRcLX3cWqnmen1Sx4NyCgN
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX8j+D7xNrj9iu
 qwS4Ju89pwzSFdryN3vtEwIo5u0yuPyjUURLX6Gpf4R0cbTWn2o+6YTwxOx2p6ZpFkXpqJ7V/vu
 LT8KKEhaRZV5tLx6Ze80R5pSuH4nJSQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX3/Rppj8KBjJY
 4Q67+xdSmW1NB4uWCQwFzGHK3cFOV7t1IDvEf3UZw0fV4wsoJeCmKmVbMR4iCvvxCsQM0BvdHkg
 LCs1Z2zO7hrQrvWWTuSg2uaKRrlwmIAYrQWmCdW8mBCBa80700IGQMNELW/9mzWOJDVEhfHpI29
 cgTA65qxnmfal+TRNx32EFmsrHnC9CkbBInvedk0bPY6NUa5e8rlhQ+KW7MDurW1cJ0zdiV426D
 2ME+RNFFIO/GKQCRUzr2Hr93+akyeusvhyCwzwsb4gqVVy3fsHphUq/OmLeToLJIC79F5Fn7s5M
 j1b4VKERRGEGoAuiXQTi0xOBQ1OxavxxjFeacvtRJVoUThTyD54cCt5jzPEYOoLVw4r20dMJ+Dm
 9tI38bymWFUUmJl/9Nd94Y2uIJOHX3LFG7RfgYizEsdciJb15U3tFUMV9j+epop3OXPoFp64y+I
 jeYlut1/XQbAQtBKoeA==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3622b3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YNQv7Wq190UJ8kr6mkwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: UzKMpAWMkd9UQ7H39v2rx1id_eQfv1b_
X-Proofpoint-ORIG-GUID: UzKMpAWMkd9UQ7H39v2rx1id_eQfv1b_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Now that the Gen3 virtual channel macros have been replaced with Gen4
macros in both main IIO ADC driver and auxiliary ADC_TM driver, remove
the Gen3 macros as they are no longer used.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index d3f37d41e03b..ecfc6784a45a 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -40,7 +40,6 @@
 #define ADC5_GEN3_CONV_ERR_CLR_REQ		BIT(0)
 
 #define ADC5_GEN3_SID				0x4f
-#define ADC5_GEN3_SID_MASK			GENMASK(3, 0)
 #define ADC5_GEN4_SID_MASK			GENMASK(4, 0)
 #define ADC5_GEN4_BUS_INDEX_MASK		GENMASK(6, 5)
 
@@ -78,10 +77,6 @@
 #define ADC5_GEN3_CONV_REQ			0xe5
 #define ADC5_GEN3_CONV_REQ_REQ			BIT(0)
 
-#define ADC5_GEN3_VIRTUAL_SID_MASK		GENMASK(15, 8)
-#define ADC5_GEN3_CHANNEL_MASK			GENMASK(7, 0)
-#define ADC5_GEN3_V_CHAN(x)		\
-	(FIELD_PREP(ADC5_GEN3_VIRTUAL_SID_MASK, (x).sid) | (x).channel)
 #define ADC5_GEN4_V_CHAN_BUS_INDEX_MASK		GENMASK(14, 13)
 #define ADC5_GEN4_V_CHAN_SID_MASK		GENMASK(12, 8)
 #define ADC5_GEN4_V_CHAN_CHANNEL_MASK		GENMASK(7, 0)

-- 
2.43.0

