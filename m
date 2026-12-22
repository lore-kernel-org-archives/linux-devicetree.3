Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952716;
	b=BsPV3F4ItggH/NRIknGHKJdpF1HyXwEY/6jAmeKb+rc7ub5qR3B4AFqVJt+5UVr4ZCJu
	 BgkLgt03BN+U2HX8t0AuTeDc6whlrXf4w9CW7WPLTZJh0Nw1lCBnnBUHLoLO4672QeFGl
	 Pf5eaM4xTpJohvgI34eZB4DXbjZU1EgNuMpc8WVJkoUy7lxXKlDzXpY15cCj0ezOpxE3u
	 rUUS8pwy2vIAqf6qakuMLfo7Q7OaJy4mh5DyM5ZD9+5D2HmLOZAws4Jk3R/i4s5+kpWhh
	 TD6PB+8GhqiOiH+hp+j4oKR0nBvhAppiT4X5j6yFhnKbasqAc7VfYe6RoxICceachuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
	b=zeVVDfMdcNUbHQtvNMyFiwx3MJE2bJJe2WUCCvna9VQzaE5y0HX2GqnI9N7kSM1g5D9K
	 9k5Xm6BFbilmMpN+cuBe6Eey0JNxAd8NL6f+q95h/vWepvUYnFKA6SsVJKj9q1/NRhdqx
	 b8BUQLZB8fEvVLgA3fowhyVtBO9M9281mu0lWsYyTXlRqg7fESybeFX/CQRw0janyZgjp
	 IcqKmJ7Z7posrQsD09aPsekGv1MdPRu7eNBbRawDiFRrP/pi3IEplAetmTBgoLzmQ86og
	 qKPqqmgB/elVN0D/OlZ2z09/kLPCRJ8gDKNkmbTFtYZZBAsTd/+QSKVmVYxFDrlIiag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2EG5SyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0JWDsqW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835DD606A683
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835DD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2EG5SyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0JWDsqW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSbX1303998
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=; b=M2EG5SySul+/X4m1
	6m6fMzchgKBfSejTiKD4nuhMJLEaMEBTdthOnyZBKqmTxEjiJT7zne4G8Hh1TqAN
	ZmizodMltk56LS5rAHOsTDn323KWnjq9oCHDqwSTps82Dch1TmyQD2Pq3yWcDt9z
	mGPpQd+Df1sjP39MOe7QILX3id2JJXFTwAZD5cW9e9VQCfHxyPoZ4TD3qfBxeOkZ
	kPj0SynTL2FAHVocW5VwMDusbRZuFmsJfkykgB2mTlPyRMC7/HFLEmv4KEEUiYTp
	d/r8BPXpAAMalxGUnCiatukBOFCvAsDMCGSvbxRCl1rpTpEz/U69uoJAIQkoLVOk
	w54Rug==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9534bc86563so150444785a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952714; x=1798557514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
        b=D0JWDsqWl75BbAy05p/Tfz8nrAG+e1ia/absF3ZovV8Mxacw2PCh80OZQdp/ps8nzJ
         qB4myelfAXedCz8w72Q8FHDipde9zkaD8OKNcZ4r/RSMPWrFCvRmdJGAiXHk0CPwdTjc
         spTSCsVG5F2xRPB0/Ri8+oP1oIKQ5wy3/hNSdIMqOdelfp2iVYm9w2fJY3r1cOAfBdbs
         SYb1B8khAktJYaGN+Epi7MdBTP2ahYFlYVQiM74kbMTguyUNAv0Jw23yx9NurfR5WAKc
         XNWsbtyVJ0pBKzT5h2vSWaTwAd8K/BW4iV1uLT+PaNY/9+awdUd34k4sXsV/GY6/On4l
         UhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952714; x=1798557514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
        b=2AufvSfkDoT+tIJ9cfzQ/O9IuKABQm4wQ/ph9T7ItjuGUj5aj9y+079ciGqwiwWGRE
         DPYtZQq5uftXsojnFEd18OTbZDT1rMlt5y/NCizK9Cg6pJH2S66C3dc3Gpzjx+utCGeP
         G28klG7oU5TqBYlthGLnYpyXGBRpHACKIGYX5oBftczBURUfVCDD39Cvi5e2XVYD7pbN
         QaBqC0yuerd+v0rifc24ewA167gPn1NyDhxYCMISzZbMrmKzv0tsdefWSYcfHH343b+H
         RLMwJ1Tx0dT39wbsgEDkawueMEV95l5IcMCInke31kL2ClHnVzgJORJdTuv0KzksIijw
         ft+A==
X-Forwarded-Encrypted: i=1; AL+hErEMJ4oM6DpcsYE/4DW29959slTWCIG/m1W94PQ9tiMUEIq1SmaiF4pv5UjYrtB4nHW/uQdRMke6j2Yw@vger.kernel.org
X-Gm-Message-State: AB4q+uFyYBOS4Se36nRyYcTWgnx8WPm8UoZqXv53CdMk9/7NAhVfq5/H
	wwsYRa0AFf3K3nU5kgFhvQhG4KP418ZMDyJr3AD8lJDZH3h4993VXmwCdnz3x7njkptAJMeVO1d
	NT4c05t4CxPgKQ0L4SkqQDsmlz4P5QKlvlhwugAySIFSnO5OoR98Fjdfy/qGGCYBT
X-Gm-Gg: AZFdTZciv6t6DzfnwmBqLf+k9H1qFx0dvFva7A/gEVLIUXGjKs1KKSOTDcFh1rT5rtc
	fWf3vsKztJbhkrqMwvNisrV2Gh0QJSVfXXBly9U12HFhcXKeUQ0HPuXwAiDBuGy+Oyi8SUHatBo
	8c8WxugRhoHZmKXzg+2pq2OKaVm9FvNOOfVlwYvfgzUNvpcWXscHZGi+shl5p5Rh5g5aeFJXPam
	zGbyEci5oGwwlrAhrj7FcTmzGABs3rE07J0vgzTRbcONsFpat5uBujayTYRRpKSGgg4FPZajxEL
	d8FnemOhiLknF8QiSJr06fqLC3fg4VnY1N0zBHdg/bkxOWUDPQfCYFuJlMwOaGePah+7o4APKl1
	gmZ4YOwmEyNENXEo8h/Xo/YsFifwBT2RMWml7V0iLNXECGr+iGHhpRc6QVKhv+MVRkHpLmODjOW
	yheAKrVA==
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id af79cd13be357-9562c9bdd34mr420672785a.58.1797952713913;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id af79cd13be357-9562c9bdd34mr420662685a.58.1797952713280;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm251803366b.19.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:14 +0100
Subject: [PATCH v2 2/5] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-2-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3628;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8sppKWlaTvUpT/0eW+LMK70kvaG4ZvlduTVAktGU810=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS9uqC2u/r2XCwB/AgZH2g5NWhITQ6LvrUwT
 gZGW3UEUXSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvQAKCRDBN2bmhouD
 14d4D/9uoS9ftsZxda0PvyM8sPbnP8nTMezcVZwj/p/6Y56NgegTEb8YQKomgOT47lM0UEJIrjp
 ZcsQ+yndMnCGgW7C9ztnyuff8wk2gNR0knzbG7ETutuGOxNHCpLPcRI6ugUJirD0bP4qy9KFWvx
 MxCqPYQzrwi4AnJBMovi9/vgcKxTAX9lR1byeg7vFcKYJFFD/I8DGNXIG9QIczX5HtUMnwiDZ0s
 VFKnHIRnLOg8b4zZsFoy/3xhqrqbxt12jbWJgaj+zxVvnakynUyUXIK1mKOXJTPrjAmPyfYR6dC
 SuSCsPaoxQe7+FvXDdBSi2mBiF7hDT3Y7yObhNG+lgnOpeHCEGr2x+EGyBKan3xfYWUZQu/0w1P
 rgI2OrD9C7IIjCuu/sasdXHmlZMy2BkTOV3F6rx52OPHybM9+wrKCf63aGaVatrqQARPL5oGsXV
 kzNFyaVcv0kxxZqFq9kom9R8VCKbkcuZ26ECIUqkYUeMIhlqf3R5p9cmHqz5O/AY6J+P+9jUu8L
 BhXv9eA6Ogus2wgqFOALQ8XEJ/sNAjRVX7o+ZOK2gUAsTK9TlghWaKN6ny3CD+SiBGtuiZL/vlQ
 omerzC6y/fTopkcBT25aJE2K632ihGXMR1v6GvQA870kyWKsJo7uQWtXNLai/w+56zeCCFzUZ7q
 8Zn1u831XpjpRkg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=_JpO2rBICvOlndRWXC0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: nYWTmfI1ujVLD3PzNfLz_ldPyyLid25L
X-Proofpoint-ORIG-GUID: nYWTmfI1ujVLD3PzNfLz_ldPyyLid25L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX4go4NMfX6p6T
 1HO3ap5Le6YgHPJuZWU31hFNvsM6INbcmFvAu/JCEf4ZVvCMPn8td0Tf5+DA0q9yyNScZTUt23b
 1CihT80pz/Jg1LOUKtgVqHwC7XdtuPA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXxbzM3ZGPMTwS
 TvESWgTFfVNm/si265pZ3qJr7H0pa7Zl7YjtQMwS3bcyP/s7mrw5JoUg8C8r34rs65gqN1qsauG
 upiCqmZ+lga0Fh+bRzlkVycvXoqvSxPiS5ililU1jBBKZPaMJHvxRdpBfOH2mBRzc8qEpoSMtrb
 GXc5yEjk+lw25Er6br5ZA3TZWvbNOEbhokIdWB/eRxV25iBMxlTdvWaEB5sFQyh7L+GUvoa6Rs3
 /2vmS9h7eaPGjIEnwVIWuQBDD3d0XEi1SwzCyO1IuDFd8E58ZgyKnYU6etQDqot0BG0DSj3KswA
 NYqSkWDXmBvDpoiFEm28puvcLAEVW+OkAE74OTLgSs7Ap2YdT9XJhV537PG7q8AJbOvUNVCxtmr
 7D2OqTfmP1YGxK7XK8VTgywdNUDgWJNn2nEeZPuzxdUWHlVM1r7qGJglwtx3yQ56PdGeWZPjkTE
 o4JiPgucOWrMTya0c/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7870.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7870.c b/drivers/clk/samsung/clk-exynos7870.c
index fd39ec77804a..e9e979bca557 100644
--- a/drivers/clk/samsung/clk-exynos7870.c
+++ b/drivers/clk/samsung/clk-exynos7870.c
@@ -150,6 +150,15 @@
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR1			0x08c8
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR2			0x08cc
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_MIF			(CLK_MOUT_MIF_CMU_PERI_UART2 + 1)
+#define CLKS_NR_DISPAUD			(CLK_MOUT_DISPAUD_MI2S + 1)
+#define CLKS_NR_FSYS			(CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK + 1)
+#define CLKS_NR_G3D			(CLK_MOUT_G3D_SWITCH_USER + 1)
+#define CLKS_NR_ISP			(CLK_MOUT_ISP_VRA_USER + 1)
+#define CLKS_NR_MFCMSCL			(CLK_MOUT_MFCMSCL_MSCL_USER + 1)
+#define CLKS_NR_PERI			(CLK_GOUT_PERI_WDT_CPUCL1_PCLK + 1)
+
 static const unsigned long mif_clk_regs[] __initconst = {
 	PLL_LOCKTIME_MIF_MEM_PLL,
 	PLL_LOCKTIME_MIF_MEDIA_PLL,
@@ -731,7 +740,7 @@ static const struct samsung_cmu_info mif_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mif_gate_clks),
 	.clk_regs		= mif_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mif_clk_regs),
-	.nr_clk_ids		= MIF_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MIF,
 };
 
 /*
@@ -1009,7 +1018,7 @@ static const struct samsung_cmu_info dispaud_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(dispaud_gate_clks),
 	.clk_regs		= dispaud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(dispaud_clk_regs),
-	.nr_clk_ids		= DISPAUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_DISPAUD,
 };
 
 /*
@@ -1130,7 +1139,7 @@ static const struct samsung_cmu_info fsys_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(fsys_gate_clks),
 	.clk_regs		= fsys_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys_clk_regs),
-	.nr_clk_ids		= FSYS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS,
 };
 
 /*
@@ -1246,7 +1255,7 @@ static const struct samsung_cmu_info g3d_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(g3d_gate_clks),
 	.clk_regs		= g3d_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(g3d_clk_regs),
-	.nr_clk_ids		= G3D_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_G3D,
 };
 
 /*
@@ -1433,7 +1442,7 @@ static const struct samsung_cmu_info isp_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(isp_gate_clks),
 	.clk_regs		= isp_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(isp_clk_regs),
-	.nr_clk_ids		= ISP_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_ISP,
 };
 
 /*
@@ -1522,7 +1531,7 @@ static const struct samsung_cmu_info mfcmscl_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mfcmscl_gate_clks),
 	.clk_regs		= mfcmscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mfcmscl_clk_regs),
-	.nr_clk_ids		= MFCMSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MFCMSCL,
 };
 
 /*
@@ -1772,7 +1781,7 @@ static const struct samsung_cmu_info peri_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(peri_gate_clks),
 	.clk_regs		= peri_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peri_clk_regs),
-	.nr_clk_ids		= PERI_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERI,
 };
 
 static int __init exynos7870_cmu_probe(struct platform_device *pdev)

-- 
2.53.0

