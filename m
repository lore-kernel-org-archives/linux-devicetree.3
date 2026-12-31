Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676259;
	b=KAvvCkOE+3wf1BQnfYflvsWjsB2HKK5WQFBJcQxwd/138d9ozaaM64h3G+6/tloY+yrF
	 OPFEfe1dChyokPuou+UdGMsEbn9pPcA6RB2gM5jauI9PQwhjxO/ojw7UMP1BfNFs20dCU
	 cFekVNkx0mUbwoAx0BvcxgvDjP4KuMMK+oTJFghU7XgpJBRn5r1bgrLfonmPG5YpfTiC2
	 +V2VIoTCFNc+QhpGLrWV1wDOC1AQhVMqY/sKpsDlBfLv3yBQaKAxtjHF5+SD4HoJV9y08
	 pqQlp0Ng+DhdR2H8TIT3Yj/dnpZoQzVgxX3ObmfMV/FG5kQ9NzHSgDIACGdGQnbZtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
	b=3bVYHCUc4YWiE+362zdmmIUKBHPu6gW1j7ICukQzv+3bWoGlO5lyvYEGTfREWGeCkExu
	 P49H5qulStrZlOd/0iwqrdhHX9WyNY45JcAnDyXRMKdtAvGpyY7PgHlsrH1gKqgaQglyP
	 THGoGjgprVdVQ3WUF3osAEo9RsBiIfULtWxuIGY5xHogzv2uLhxeT1YgRzHKtG6QNxTa8
	 uDDTjA4oRxgFvLtbJkyZDzrnm7pNBMdWEg5x5c8dgv1LXq+07cvuHWDcFXu3UNfNRWAGP
	 XXGKeDYfEaX6pZBXN2q7+n5lMX8xyfRgeFb15p7WH1FNKnSTMzBiy5zUah4fBOwUxfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RfJ96x/H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6AhKOWc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A67606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfJ96x/H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6AhKOWc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUKpBjR3190425
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=; b=RfJ96x/HfyTIJowu
	cZtNHUv4+jDZWrWkDeo5VF3QGysWw0LJmKuXIuAoT2i9TX8fK/pENVp0fXpIEgwX
	Tud5uYiLUn60ireQhyIEICvWWBP4w5qc6LcEi1H38VdpQqZYe2ZUb8wS5UC/gWG4
	+3dYrIxKICA75bNjGEYplYKRsOvMZzpK4k55RRsUfESoagoQCYcbpGQnk5M4BRVs
	63xtJQjhPrDlulBB8cfljs2Fn7UNsgU81H2IDbeC360egFylCHz5S7DS/koiV4tT
	p781sZi5oRwdHRsk1GScZsQGPRFJEgFB3jtMomJ1fYJ+GnY6RsBVhAfwuHHeJcXt
	e889ZQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8bxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:37 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso4999566a12.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798676257; x=1799281057; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
        b=D6AhKOWcBFmvZQC4xPn/pQ1IfsQQy51AGpQ1W3LX/2s3S8GjT3jeXQ5vraPX5+np+h
         fNTvUg+kmDb2yXbvxtEfpvTdVyH1u0qJoCR1u/t7+Aw6QIz0veSdYcPPd1mnVOMwcZwg
         I9IdEJw/MtlZGKe5z/Q4zVDf51RwkBVkLbqRTWSsud5pqoDurNw5FHv9c//ZCLaCsNz9
         Dg+8KmpmAUBH5mhBPZU3Ndx/ty+SRQ8mpwA5SCDl8A5qqWaL3oJS2OA2pjitoEeHosRo
         EumhddfMTVP351neu4f/6BR6OLxiGOvslMsXsup7JO18hwV645CQCliFlZ8FtF9W7lRK
         aD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676257; x=1799281057;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
        b=EwyQseaez2VOyEamqH5I1xmvnw6eUo3oNjD29JDmbPaBg0VWUcwgLSKelzjj6Xq7X5
         5cnKoGpxZBKw01W1cCRTucXfjr1DFGgnKFvxXwkjLb2/KvEhbAA9hYWavRfavylt/bJU
         f0f7JPjl/+thjhV94rOBYWYyzvFcHpus2xnz01L00s48s9a/p2wtQ29rdKo1e+8mE2YN
         OGuKbA9mUPkW0i4NbSxQitQOCE2BGC4jCqvf9qw1feBeFtUzAfgZ7PTXIdBFji6nXvCO
         uiwzCeIC+PmNkNEc52nJNmKgiAqL6NlC6yhR8zBYzY4IH8sJuJB6bYSRtHlhEyMrSZru
         gZGA==
X-Forwarded-Encrypted: i=1; AL+hErHfyADYVFPpUuVFW1Yqtf9co6LuPOXKdMhcCBD0qpDE3nuZgvNFWDUjJ+/XG1eaDcR803qYwmtXhP6J@vger.kernel.org
X-Gm-Message-State: AB4q+uGD9ImBTCPWW7qf+ylDW66LT29L1nH1jQmsptY1FwoAs9I4lL3C
	naDbyCJu4ar0cwH8LcxFNmBjK5Kdq9jXW7eNxkG2L+x8W2C1yEqBxHpAOAtRloRV4vOmDXMe4c/
	YY/N3p718xwJb+sv02dJUm8kInEGKlaFeiYlOw96I9+gyzjuCOVt9+30K4D6Re3LT
X-Gm-Gg: AZFdTZcX57Vvt/NIDnBcVNlgLA4v3UidOqPQtTXD8YVa/0AJmc2yX7xMsQGLQuy0mPK
	0snMpCHOaILlldTUPo/ZeyWvjjL/Q5QbUS8QjBultcfzWnun2O6ebJd3xndJMulOg9GSIY90x/9
	zaNKuORjd29BcsGkZ4mOeVcg+rj+UNMcBh0DVEu5+gCmG+U94Y3SPsq3X7CQC2IN6FXXy366pgr
	xZC0Ra4GdPEKeqeVlt8fhV3dlT0hnFljQpPXalF+ASZH45HI+4neMkMaDlLyWYw8IkKwnOsEPDx
	6iTNHUF7onHcGxUihnQ2QmkJEjYHML85jJND9z9FUOq7pyajGVtcv0VaTzuu0ZiJ3lA0O8k1rlz
	vFXC4Oo0F4hwpnFZ4gUEmedGS61Kjc8TP2++auHgsld61VTHA01DeUoIkxN5ANxM8Aamzp6V9Dp
	22H7HAOLW4
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id adf61e73a8af0-430dabf255bmr25135842637.6.1798676257045;
        Wed, 30 Dec 2026 16:17:37 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id adf61e73a8af0-430dabf255bmr25135818637.6.1798676256571;
        Wed, 30 Dec 2026 16:17:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:17:36 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:47:01 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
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
Message-Id: <20261231-nord-gpu1-v3-3-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=813;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6u4QBHd4sd+gdgvHorld+OP+VBa1pW1pUZApw5YILjg=;
 b=NxfG8b8s6rGptZplXI+e39VKu3NTtwpXRl2ao8GH0/AQdBcIgKC8cPNkDd4SQ/Uxv/Ai5if3O
 2oG0jISE+rxAq0kEtRTK2i55JQj4ZFgtb/rpA5RCx28YSWMuGJsRqck
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: HP7ZAyZtipPRcJQPdVGgM0k3969-D245
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX0ucDYI6gMMb2
 Fi8Ip7Xl9hlHVUdKluK13J1EI1v4zjanrdxhRzBGpitqo3ZczHPO/ZQLqk22EDifjwEkjwLUeWc
 5FjNODBfvk2CQOyiYFlfnPdX58FtA/JJXPBoHVeGlqat+mjeYNw7QlpQ0vTB4r51ZcYxUxxP2ij
 MNtef+LEhXDwCx7LxVOeX5n/zcpTethjYq0w48IQM/yQqof1X3raTrZUwV78C5oYnLj3lTDKgH+
 1MwaxX1a4kpWKNU1lRtrveqS1x4GG8TSWdm1RjjSDBBvZjzoVfLtEYMVftki5r7+PYAb3Rl0GcJ
 Y8EqXVhojgE+1k9WfB1UykVN0eRq05KFP1gWx4BpK1DbgHOOyF5e7ZQPHgJ/TdqEC6yOi0M0zWM
 tJTF9gYh0yJwIdj3Me9yZZWIppOlOn4rJF9Fs1LunNratmd/UqUtCVNYQXs7vZRQ/d9FH0rVNlN
 b8TUz+GLHoyZgUcL2qA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX8KFXepUOGgAI
 u3X2e+EeWKLlRQBq9jm6DziDLEbKVR4wN0myvZ8ctQeBGdwypLihrN9+RWLstJO7Rw90Unr5Iw/
 017bNq3zM2U9z+VqIfa/psO7Rmilf+U=
X-Proofpoint-ORIG-GUID: HP7ZAyZtipPRcJQPdVGgM0k3969-D245
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b359f21 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Xl3f10jGzgz6Ja07nhwA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310000

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable the Adreno 753 GPU on the Nord RRD board and provide the
firmware path for its zap shader.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..b496fadee123 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,18 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
+	status = "okay";
+};
+
+&gpu_0 {
+	status = "okay";
+};
+
+&gpu_0_zap_shader {
+	firmware-name = "qcom/nord/gen71300_zap.mbn";
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 

-- 
2.55.0

