Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680991;
	b=M/VG3+TftMlNWe6ahQsHsWZ2N0A5G5qFu5iXx117rIdwKclwi4OGQK4hoRRGgutYpEmo
	 lmCBMoeHzXOMhUUT4kEqGUR2C1A8o3igs9hgclYzlhBtz/C6piPy4r2/T5Z4BZZ6WD+rg
	 bBnzjiK/WkwVizdENoj13V2r83FJ1O7B+vy6pTpbB01hryVYRl+2bCdky50f8N9LvhzDJ
	 2N4QLe3vw9+d6wtn2NCTTQ9jgtcYDO70pOw9lYSbX5zzxJG8CFeQl12nGrBT8Wy5EJI5i
	 ZlA5N/VRx//rOBVmpb5+FormTpnEjVfsePKWfS1KgMHMHKFomNsbo+Sevdgls0xHc0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680991;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
	b=WCen7znktVU+4o82pz848A9MI8moNAsmE2L+U+iM/tim5sUS8eqN423p8zNfR31mj/ea
	 0iOGhx6xfSjIpmj9rj513nd7zFh7KQrfP9ovCeiA5NI7epP9UQqFDWK9jRB09KIYQUHy7
	 kBFsNFrYT1yKXnPQo/FazD6/kA3iD2dLh2umcxHXts8bvyzl7KbvSeocpelqZkSbemPlz
	 79QFlvmR4+U2eHDiXJXLUuaIZDOX9EWbMxwUVq3xquTPJOQLn8m/KtlHzWWn68FvUzJyL
	 oNQYWIY72SbCAZL0JivrUWYIwkK5PjuOLozgsEwc8KXexqtRuQCIbYGisiQGjEYDLwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRjt0+JB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GBhrTN7i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB565606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB565606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRjt0+JB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GBhrTN7i
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u0NM3004462
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=; b=jRjt0+JBrY1+GSWw
	UoTZO6cNl4VOKcorOdGDlop5xsIfIpYEhpiglnEZhgNJIUjMmjErG4kHgJK5p8Ns
	sRsrqyYGIScQtGYhtsssU1/xqC4MJm0NMPopZtOc4RI9x4ydrs3wdxL+NN6+9chv
	pYn2zx3qz1AfvyUAhTR7H19NX+5ZejRucpD0dmuKdw436ZPLlEtPLs7K1B+70tjk
	ot1SkVsnnTDZop+GLoSls/+AfRAGCNSR4SY/qBW1tOHwmjWT2Douwjo3A/aQha54
	bbd9FJjdltQZkMkxtk8MXk7kYAPcVikZLAYiVyAz4tAT30mO/+a6X4XvmIEWigG4
	+oHm3A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-948d83322f6so504479485a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680989; x=1798285789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
        b=GBhrTN7i/N40SLtysAtqxWGksfcf3gHey1OkT+SbFmlNCFWGCA9mWHr6iwCPyH7Y4g
         hE5RuY7XAcFw+7LwJZj4tLewQ6OrvqgbHM+7tKsaPNlNemCKvTkSOo1IxWMKSQSuSunn
         T0nPdjTlYIRNO6karrLyaNNMhrmzF+7xHYwlxNy2YwVGLiryCJiSdHzBpD2ngXkjHU/k
         /OXQiKQRZncYGYYC10HV9fkjQw797HV7jpQVQnuxzNaLHmCfxqvtZv94e5/YgGM3JHda
         A2Q/yQAUUMu+VRHhACIiLvfTWCcUJA+G2myi/KXJjZg6A/tCSoJhP22yna9HfbWlAXJl
         jEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680989; x=1798285789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
        b=HXJbABF4h0/NAhSXG2ssJ/j3f5myM6v8hPEK209DF7quxsyS1Er6fgVYtfp8CPUt2+
         Trpy7lXrCDWS7DnPfRsi0UNWX6z8Zlxz2BtsFrJcwP5VFFHHxDhddtgyqP6s+m4IXfy+
         1FKH5NtmHVy+QAJuBmVZevW7DuLERAYEX0P4LaXkTfhzgZny3MvQ1ojahPeVloNrPKIY
         jKmLYfiqbGT9nvjWPcTnRo9jwaJt/dzLSnhm7ZdWZh9WCF628vBAz/Bbly6x7H71GOU2
         2/3uCdgJUc2Maj5NfdCjY7l76wbw6Gq4yTOF7JqtFrB1SvpQ8M0O7u+mzs2OlfmKii5V
         zGjA==
X-Forwarded-Encrypted: i=1; AL+hErHbcPSDVkWCwefz8ib/yGCpL9Pzd0P6EgMd8MpNakBI/imEBA29vTcWSl9fJzLIjLczlfJMzQkV1c48@vger.kernel.org
X-Gm-Message-State: AB4q+uHzBUsF/O2nLsLqJyMyJEruopAtqO9/dK71Tu6uAXKgHMckt+zL
	Hyga8D66Eq4gEk8iTkdaHIxKPC+ez7kycuBA5ojalso7uHwNkXaTnPvsbTT9HPErLHwCpFqlQVM
	Vn8SkPUY9cFx6ImTqB99QZlh859T/acey+xiKEh3GcixqRatuKZX5ayzqE13Qdcdr
X-Gm-Gg: AZFdTZegvIclmlY93eqMG050/kYZGQVTiRnEk+iSl33nYCUICxV/u1wmmfox05Rf4en
	S/oEOQ6FLfzhDr0D0cV3hHocdM0H6KW3DbhmAe9Gt0RZJ3UhmoIvml+4uKT9A4nl1Vpfjh2mVmN
	h2lhqN1f7ZQ+0xZUhugAsGpG9WPChIbf7pHfCozuk7OwU8KISJQ+zeI8dBkiTRXAf3iAWGo4uj2
	KF2MNUCygnZBUEgUbg8Or0fOS4flC7VB1z2laBhih1wgHaXSEBH9IjI0+3DZpTKqUSl86I7iLzq
	yvOCYmyhuTWfV0Clhv2Dc5QUbP84IZITWYU02ShikCv+eVTYbavdHD87dlH2r7dXcS2kuFR/aIb
	UPYNIKA0BFyQFyuk8UyvfjhZSm8eKUnuS96QJYZf8gLjbzAO11/5ngnMKXiliCZl8pTz671+8h2
	o8MRxVwUBXR7q4Psn+1bQitwq96Dk3TTzBZJd4HSvXFs96tKoNtM1LBmgiratX/d5dsGTEtK86
X-Received: by 2002:a05:620a:4711:b0:949:7c8c:54dd with SMTP id af79cd13be357-951de86a5c2mr255590385a.59.1797680989178;
        Sat, 19 Dec 2026 03:49:49 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:949:7c8c:54dd with SMTP id af79cd13be357-951de86a5c2mr255587385a.59.1797680988704;
        Sat, 19 Dec 2026 03:49:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:04 +0200
Subject: [PATCH v2 17/18] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-17-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2624;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ophaxfGA3GsA5Ta33tDpWFTpUHAbBt1UnyUdOebCGws=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zavv6l20cFW0IF/rra5HI4vPsRUR/wUiBXpuTUtIXRO
 pXvvgV1MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAivA7sv1mq5kVXWR9nl3+/
 55Jx5cu6g+ft5i4+9LSg2VbvxdkDb0K4i4zOygXOkNdyeeC764TQn6tHWj42BZ2I5dBVfrcpi6F
 vndhnAU//jtSUOsnMLJ3G/YzsFh6RLd8fzwqdyVG6mO2UTk7gyXbbzd0qYrM527QYYpZuveE0m+
 Xa7eKizAlaa2dJ3jZNuCh/n5/1xcY8A8kzWTmGwhMWRVZJnktay/L9/Xkm0UtFORwRDyRlRI7mn
 pJfFP7vyTW2Du9LnJFHpwQ6a1+u/fB71Vsnt20b/ZX45Pjs1jpci6ltillmFf11reormRk10Y5P
 5vQcMMrzrjmy4oLwHS2j3xU8yv+bA7jluZZblKpGNC4BAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX3Oba1ofZaZly
 WQe8jACa+cKwB/MJp9OlQCDAs31DLXtqT0dWoa7A+ewo9qZpr9WeDnbpTi7j7CH3WvJJeHqcXn6
 +NItNXWBNe/CnymqOeHdMvM2z2WxQ0Y=
X-Proofpoint-GUID: sHYauFksU3L8AhYN71ZB7-Kb_5p3WBXH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX/N4FXhp3J7rO
 AV9BddSlq42+9Sl1YR3YNdoSV23WoJhrOuCBrf/TOdWx5ryYeiLOZikZvgma6jRYHs95qYza8qX
 9rFLPvOHVVmAq2gWcfmUuzXScxyUQLzbunv9NBv+AKtCI+mrUjXGc8a25Sw1YFeqYror0uCLY50
 E7VulEmsEZEZcvOwODnVdgdl0IkbS5ZjuBnSIqUQ3vL83EFdaJIkNSFwSjIoGxxRTu4Xlq5hO8Z
 i9UoFySugjxyBhWNtYMgSEUdynSDVJqvgwJOdTPILN+LP58uWt94Uk76cdfE274A/KVCLBF7t6u
 vUNeC05GMFjrg3jYMJ4celgdFh8HpGciU+JWfm5B6aWfG3OR2gEYDTPPj44kFCJ9QuAo7p3qMED
 d4qSEkoM8NAzB/TJ7o3jrovkPdckzFWFqV0uGzFT8oP7c8CdonRhZwfATy0Q61hzi4/KMnfJ590
 VWvsutXEHvdGshql+Cg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f5e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5ZyrzoHgGNSj05hBIYsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: sHYauFksU3L8AhYN71ZB7-Kb_5p3WBXH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. MSM8226
has no GX GDSC and is left alone.

Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until late_initcall_sync")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..c6aa7da577d7 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				       struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3

