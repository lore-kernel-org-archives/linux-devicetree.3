Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502161;
	b=aKiB2fDjX51/Mry0Qe0s7znfYi8RL4Cb9WmWsQ74ICwPkNm8Na/gjvfhnBVGies/iua3
	 LHDmSsyGMyVmKXiiw6soqgCxAhwiqgdGzevagpYwCsdCE6eQ9dN7CKWJD6bzPULFL3XNh
	 3zHyN3rw1xtSsL1pxP5ybbhxeyiIys3YaD7VxN6XQtBKzVsbSKUZSHQAYReyH4dui8bLl
	 oxR2reOemHOQZpDYRNykbALfhwjiibmj1ZJBKscyedLJXFQy0NfAgStVyWU7aznBnxLQZ
	 BhJZGu5kkWZ3kriFUljaszfmlnjRCytb5A8X5UH9+tqSKp64ymSBx0iMD1hBWNzOX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=uaY3tZr9deI+/859wJSHnRmWFG/z5iPVnqCRZuu5XZVljpj864FLYPpcENKGwmhI57RM
	 SGY5Sq0PxLenZHKc0lCUgdI7QkUIiySlpzDH5RTL016tznNczkqLrmapAmwUOuLWuOZKi
	 dHZwAI4BG3SPgJ+RX8NVVki7WSZy50JZxZfw1ZBXEBgX4UoxCx0ayAKNnFkEkZPcr8Vy2
	 69FAJYm7S437TrN5ZG5HFBGt8WcrL0jNYj/WHJ9UI08K984pBvAadlwaVRMhArrf/zgcm
	 rlyIn0rU66Xa9ufI4xXCs5xs1Y7DznqC73+oB8+SSiW/M7p5qSeqAljlgLwaGcjn3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv5srOyd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5463D606A6B2
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5463D606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv5srOyd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blBJ1859706
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=cnUF08H4CGCwvpDW
	7ucm76GWFWEKpE/LCvE/mYX3qJM6FrB3qa68LF74oEJWfMqK9NJhmETFJAOYAwKQ
	kJg27GIUYQUM1Ajs9OZODyFp36lj4ykcBSVx5wOxOgZqoZ+JUkUk7s+hvVELhDQs
	iXtab7gRcD7aHSL/eY15Tjai9yUAl+oblt98TvEva6aBcN6FlaYDsLRZwINELk/V
	PpANbwsccdNus/6daliwTCLUCW6WOOSOa8JuKOH2jhxp4aGUVfY57d+dPCMd+lOE
	nxCVBk3e9fd+GjF8LPdGemKt+N4tx4yp0F6XxBbFB5gJSMjThRYZmg2bRUsHoBx3
	Fgd2+w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so116810585a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502160; x=1798106960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=Fv5srOydU4Nn7iEQoA4Qgigsk8QrGnIrM+XJ3gux3pTpaaTaqPKp0h/g2klN5OWerO
         GBMHKuIRuimZoFLolJuYmmSk7mNeoRpSbE1VbSSdKUSlaIa0+4isaajx0D8JxKr7KwCC
         oKA83zzMmcXINT5Ys3JUrWORHUvkLERPSOkPTBFeEubCgTt84t0vWlqBa3YDUcKZ+LHA
         9ZVTjMRqdNVx6m8G5u1HlSo8bNG59x9Zfi1ga5FdLYBleS6yamqHVbOl8FrxI0iQAewi
         Z7hDYeQj1dY08zllYgzOsG3PhBH+NrTMLv2rdg9cki2T9TQH8lmLxNiQ0N21bnL1HsiJ
         xhKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502160; x=1798106960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=eYYWXM8OAGSBVoIg3nbPxqz8ETbVpFHpSEawBSOnP2+02ecztKzr3Qs8Bq6bRzmUah
         m8VJt+V08WOsh37Lr01obDoAjctsC0NaewkR7rNejgN71xyrPkKUIk9UWpHq9rDG0IQ1
         LYsu0ZfhPCNBfbpJS1MDS3iC7sWqCHkw7CzJbc/G18jyM5do0yzzYI8xPvyPn3GBTSQ2
         yplmjmHyHSPGsxyFNZX+kM+7EckY8AQFaXbDQjlYlzmvuFl930rumg1zY25O3tMHeuUx
         FtXOhO1v+3M3B9AHyIDvpU7OCgiUdRdFPm5HjUQWzFbkL474g6u+Rg5QMKFPUveS4vAn
         lVuw==
X-Forwarded-Encrypted: i=1; AL+hErGVlByce/TxcRMgS/xdSPgULsSe5QVkriejcC14qMqtGhan1T15EgJmb0kO36sk/SLfO7ZPIZOq7cEZ@vger.kernel.org
X-Gm-Message-State: AB4q+uE+h9lzzQUB9hqrgdvexVVgLgEYh5ofvvI388SKi14SIxDDMSK6
	EPAOGpQ35CuyJ2qUTSQ5pNYsK7iDDil2BozLoic9L+zA/LzATWwnNlmvE++HI1VaIQly40naC0R
	WD59UQBWhUN0Gyqv64Q/qF5dEEvRJUeK1WHbDQyMJmgX+KmUldJluzMCOhxC+rVS0
X-Gm-Gg: AZFdTZc3NDcPg8aJTCWdSLcf7voulA95gPl/XU3Dz++5A7f5fHY6R2W4a0jTFGWi813
	Gs+fdq34BL/DyJ+WeusZVuL+d+X2wrkUuqKKv9Ros8rWqrDh1nn7GmPnokZwLXzRkfWdN5nkhaF
	137ZfvoCK/NDoDzfAs/rMtug2HJ83fJ/sInxXvJlW9bR57WfUZ3i0/zUVixn5GdGAUj3G/Qb8ai
	cM676AgbtLZMh2Z/8NyUwF/lCDCpDHVHpsZzK4ntCyeFNkdLz11+E/uBo8kYuomAq3+X59MhpVX
	H6FzJycTqDIr+55PuW0/aJVowZ20MqyXdR4iMJfcXojf0YxyQOUIxjvpi7kn9e9TdpVwOfF0jsN
	cXetDuqljxGWQuLUyUj66M9ELgSFr08DxflUnGWI80L/NfcKqkOjichxxi1Pxz+C6crnbFRL/vy
	VeCfM1bQEeavKyOM1p4zKUkzRNpH5+flosrCSqoYqaY2n1bG7lGoQ/AiMrAZzVheXZWZCu2f+4
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201489485a.26.1797502159612;
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201483885a.26.1797502158947;
        Thu, 17 Dec 2026 02:09:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:00 +0200
Subject: [PATCH v3 4/7] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261217-sm8150-display-card-v3-4-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCKYl3GKQvCdYtLCR3YZ4Uz6FOPo8HxrO2W
 c7+BzBBR5qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1fYSB/0es67vtOcHQGvqacL6JbuST5kYU0ffguMuqhc9ZeDcUGi10Qy/75qNXSjJXm64Rb9Yt7g
 eqRHeFy9rhnqcWqiNXj0FSPrOHrF7fpj2+WLb44fYbtQim8lu8XwA8bvPRvmFNkYcajQmKev4tq
 RpolwKR+g2jsA4zf8Vn8AXh5WYcEJWdwhsdkM03qDf3dzPHnQwiNF4kzkHcSbuAvL2asvREAiTi
 kZa4zfD3Hlr2jcH1HA9VpjL0P/JIurahUXo95NcCPIY43kdvy00jaVe2TfDiJqIFJ0k0Hh0nhrd
 K0EbCQoUf9F0kqSxzUALEyfe0oMV2wiKciJFwqOJWxTP6RgG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7LMf9+APlkCh
 cY3Jr1Jne7Mvo2BUM5eTQFiPfJiZIZD7arOv+xlsa6Y8AGslDyMh32nMfroNTNLx53dQSkZvSfg
 szZiFTb7HxQwBdDLKiVpbvtJQVvRXeY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXxYXt588g/57Q
 5a9E3O43T4cu2qXzrwuXsGmJ72kj8qAq7MY67M5RGJJXsZdvOcnauM2SGMNze6M3zSaIHLC9YQ5
 bOwgI2KOzFVWw41XfI5prQPlvy/tVTZPtPtinBvG6q47XTgMWimEvN6z35shcCPBWdKBt11I1/+
 vASM+de7X+WJO5g4zSReJNfTQhfXuHveDr5hvvnws2vaBiuIRn9gWX0Jx/1JJO9xE+ASJ4IukBK
 uFeO9py6JE9rHRsJkGn/gwgfv1+jft4GNbuX8uH9kYR3zNFdXNH0pF8i8FHu3IWEplCc2ErfHME
 sXXOepp8/QdHuwemKiDWUjUZVjomhSPfspumEUCA0T6l+EIYiziowQIMFxQRTJgKiJ7O5GPxDnX
 eQ2IdygkRTe+n/dBISMcK4jrK4S3SUPiBfNM4bNdzTwUCOM19ZC0EGQyg4MW2naLtEUaTyM83Vj
 3efxqlj3C2vMNDiVm/Q==
X-Proofpoint-ORIG-GUID: GdokHzwdRlgBmRD_qQ4KnMUUda-QvQ6Y
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4d0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: GdokHzwdRlgBmRD_qQ4KnMUUda-QvQ6Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3

