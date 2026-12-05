Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438238;
	b=Iz51siif/A9YOloVkJn/3N2FUmA0s3J4MaY9NBUYUJ07Q2+KC1AXrTZssDsx5sfg2PtT
	 cS2CtXwhV0KqBVEjomfwCy3yBennxHxCTPsjxO1RVERB6C7KWp0T/ATfdrISHerxXgUWF
	 Dt7cgUTVkwb0h+lXEbbYikzriH3zaJipJpnqudsPq3grcdfsEYv4faBmiGX2ybkQ72bjz
	 DxsPJ+PmTOUCXx2colhQFKBZsDVMu1y7kgBOQayCjCNd5QzzknXS4sWUzKmcJ3hCWGOGX
	 aIg+M1OnicgQuDIjd/rxyjXxR9mYI1TSI3irmJpd4WRisTHlhJD1bWMkbtlw7NIV+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wrbCl2kKN0ldLdLug6mvzjnRgmyDnypqTBtpIT4Nnvw=;
	b=V372pnURTop+97gguODqjykfgQMadi2tSw+N/o/N8nhCtHAZtWnXKJqOQjIMjgvmaXgh
	 b+xPFN+NhXNPblRy4IcFrj4BhbIClQ5UrGPjn3oDFGpG/6dnp9IVj0tc31C4LuG9PYST8
	 86Oyaocv5YHrOEGtLL5RJGwCwVtBaLsKEdl6oyg+Te5h8tOvS75R6W7CgquCdYhERgYg/
	 jTNie7qyhZebfOxj3MJRQPcniRKOJwqQTRtSCtOSIJt9Se2iBJSi3EcjVHPkSK802aUJA
	 iy7ctlt0ujcncDfk4l7j9/PMILcU+l0uxEt8lNIhZ6Ob0DBBEW6Tf7/ye0XjpmeQcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SHxyFEwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7JVDU1P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D686F606A32C
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 02:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D686F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SHxyFEwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7JVDU1P
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B52BkJL1269462
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 02:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wrbCl2kKN0l
	dLdLug6mvzjnRgmyDnypqTBtpIT4Nnvw=; b=SHxyFEwblau/rfCNYyAL6JzNY1N
	ziHLChWwK+xjpPqr2b6ix2aMJ/tg77HdO6NsWj81k+bAFX6zKMqqEwWniCuTdVed
	JxuE7zOtxFDkOkCY+7YD93MfuSc6AHBdFWDGvr4f7opc6Phi1Q45cfDi4hdM7hRk
	ATpaIMs4um30rmyqzY6v7NzGHaG8bvZQtagRyZohV9x7AqJYygPJusS6MOHRLYDb
	NhYJ1MjimSyVwRCRDJx3vFTeVraBs7VPwsHAh50j14kHcrMvkMvu3ugPy0h0MDMz
	lIBxNvg4FZhRnUfcbhquJUMsMIKBK9nPOlyUXwE9K/PdPU2FaCPuARhbD4w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc9m6g1tf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 02:37:15 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2279857eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 18:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796438235; x=1797043035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrbCl2kKN0ldLdLug6mvzjnRgmyDnypqTBtpIT4Nnvw=;
        b=B7JVDU1PazmRH2cJvUO7BchOVOPaN4vHN9aYc2XNxvn4c1ZHbV80+0hF3fWkiadYoQ
         aw2vvI1BCgSPJw5IfMgMSp6C5LJcDCt06upeHkaw9/wIZPMD/NiYmOLvvRqSjJYKN+yD
         DHH/lE/AOCjcdAAc0FSxqpVJ8Tn58uZ5YEJFndao4pRHy0hZ4p4XdD/Sg7zjsdv2tYKp
         9TeYwItlekJSUmPoLsyqpwkh7SK7v+9Gb3NVgdvVYOGC0zMGfIlPSPqzqENa3KOZY0Sf
         vvYa/b0rgRxaHeaYGE76pD329YmN0HFzKP6iAIL3zXpyNwIwYDqt48gebJrJnFe2Eyig
         eRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438235; x=1797043035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wrbCl2kKN0ldLdLug6mvzjnRgmyDnypqTBtpIT4Nnvw=;
        b=rqPKW8m4jjfn3gEye207k2Ar5fc88OYI+Tw54xcXScnl8qnOHL9K0XvB3nJiXr4ome
         /lhcAK6jpVu+V8DNiwn9lwIxEUD8OUoz+S5WW15IOrZ44XkAa+n1yRocxXXYyPh241De
         jzPyNE88GJqfC5pelLA8Zz8S/QJbLAmO0z4hvZTeitk7jnn41tqOuP14UQnPIzy9LCFd
         /T4d5QwpNlLwNjTBpeQ7WKd0+3b9DDsPDKlt8BgQJfSVjkAj1mnIhjtyubKhMtnoYZyV
         d1H0BONfIJ3/Sxkf7Yxdod6BvO2efPJ3rOAM8rl7fFTFEdxvaUzw05BTetzvjynMaj80
         u2tQ==
X-Forwarded-Encrypted: i=1; AL+hErHEwIS8k+tZ/yoFcNP/tyxWPoMkgQJTgyoDw7LSFhl3vamzsjcFGYnkXGX9CWO98GUJATzhMBaxImIF@vger.kernel.org
X-Gm-Message-State: APuU4Z/bE15ZfXLMumbwp2HwV9ztbv86OO5eNeuSu9xg/P4jMHH44mS9
	pBpClvD9wOKhhF2MkJr4dK7SrHEaR9DvLob2h/LhC4qblIpTyrO7WucMKDjsHZuy95xq6KlKVFW
	N/mKiWmsDg44is/XMObhryOlpXCCbp/VjOX7+CFnPZaHCY+VTS2mrx89Q1NGt/dtx
X-Gm-Gg: AZFdTZdllnFyDdFB29Jo1x4GKylTnBYpOOCLjwX/pIsnb5KnlHiCSaProtJn8ge7Hnn
	YJW7ZzfErdVcaH53zgJ6xe1/01CYJHnheP1lgP1CSxhuNtNawbq6Z1fDC3WA3uGl+R2x7WxS3lw
	TgV7kKhuEbNP6CAaVxDjM/SZL2LctJJcNBtfsBUoAqJnJdA2AFSF050BMY1vsJ6hs863xHkzt15
	KzM85IGa7sMr6ecOQDtn4qEgfeRvtMzFuQEcO4m2HnnjyPquTRwN+pDGwXCJPM4HmtKQ5lC8ujv
	8pxxp8M8hdQKVojqD2MXVjalDN0bgZA21BIfIu/+weZluTODsyLUc6Ox3tQZiDqPGIXJPMSD8JC
	x+B9gN1fwxESZlO51THm5LwAe/1e/+BK/P/VMI1HU9d0lbdRfJyLQ9ENJz00AKVyzfgngz3PzI5
	GV
X-Received: by 2002:a05:7301:3034:b0:387:44b0:2e11 with SMTP id 5a478bee46e88-3875225a712mr3731387eec.42.1796438234526;
        Fri, 04 Dec 2026 18:37:14 -0800 (PST)
X-Received: by 2002:a05:7301:3034:b0:387:44b0:2e11 with SMTP id 5a478bee46e88-3875225a712mr3731355eec.42.1796438233960;
        Fri, 04 Dec 2026 18:37:13 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17733792eec.7.2026.12.04.18.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:37:13 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v3 2/2] mmc: sdhci-msm: Add support for firmware-managed resource platforms
Date: Sat,  5 Dec 2026 08:06:48 +0530
Message-Id: <20261205023648.2984145-3-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
References: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX0m3nugETlEoc
 biMg3O9JRaRXS5AvGFmsVqU/PQLiV3yFsH4US+zskScX9io/Ll8EYs7NmBsBgGJRxn3YQMuXD8R
 Aypvs9TL2nB+gDrhDRpAHEfIKnKIo7M=
X-Authority-Analysis: v=2.4 cv=baT+w+PB c=1 sm=1 tr=0 ts=6b1378db cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VviYaWC4LdFUK5INDHsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: jvpP1sHjODHbrJo1sHpnsMjtCojSmWXU
X-Proofpoint-ORIG-GUID: jvpP1sHjODHbrJo1sHpnsMjtCojSmWXU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX5uRbtqyptQo1
 0fu4AIbudINmAFKhIa+MmnmXUkn9YqNTYU5pszVuf90DcY46wghHgmyfW/v/h/ZgsX/ibUmbDL8
 ZIlQIAQ6UYrnxjUlAmZuJOuZ12pN/w75O+hZyMMNe6VUG+NY4oSspCBojn/Kv5iubKHSRT/f2lr
 V1fycQ/MULEdohyLKs+CFqEGg+R6XffkT5vfvQ76n4fXyKO8lccuMCaBi5uAEgo8LLYlDKhkNrd
 E3iFtWZdI4Bhpg5+yAv4ozk3V/bs5VSgxeDhgfWjjgdQHMie13KVkJRYkvJh3iRjo0Z55S84WH5
 exP8Dfn2fjZoJkY3YpgtPNqXSAQ0XKYCN0ALVq9wU6TNFyHziSpDdlCwKs+/1j7TvDYlL0Dha39
 nfJtylSi/bckAZGhrsFmI7/GByLwZoiPmA67sY1N8qI/OuVDhAeqNWydepdHKwPlcYHOgaGTWdd
 Caa9FOpOGPX3MeODWug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 impostorscore=0 phishscore=0 suspectscore=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050010

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

Introduce a firmware-managed variant of the sdhci-msm driver that
operates through this abstraction instead of directly programming GCC
clocks and PMIC regulators.

The firmware-managed model uses two logical power domains, attached at
probe time via devm_pm_domain_attach_list():

  - "power" domain: governs SDCC rail power state. PD_FLAG_DEV_LINK_ON
    creates a device link with DL_FLAG_RPM_ACTIVE, powering on the domain
    synchronously during devm_pm_domain_attach_list() so MMIO is
    accessible before probe reads any registers. The device link drives
    the full runtime PM lifecycle; no manual pm_runtime calls are made on
    the domain device.

  - "perf" domain: the SCMI perf domain driver populates OPPs at probe
    time by querying the firmware-reported performance levels via
    perf_ops->device_opps_add(). Clock rate selection uses
    dev_pm_opp_find_freq_floor() to locate the nearest OPP at or below
    the requested frequency, then dev_pm_opp_set_opp() to apply it,
    rather than directly programming the GCC clock tree.

A new variant sdhci_msm_fw_v5_var is introduced with the compatible
string "qcom,nord-sdhci". Detection is automatic at probe: a non-NULL
pd_data.pd_names in the variant descriptor marks the platform as
firmware-managed, causing probe to select firmware-specific platform
data (sdhci_msm_fw_pdata) and ops (sdhci_msm_fw_ops).

The firmware-managed ops provide:
  - sdhci_msm_fw_get_max_clock: queries the perf domain OPP table
    using dev_pm_opp_find_freq_floor() at ULONG_MAX to discover the
    maximum supported frequency, replacing the direct GCC readout.
  - sdhci_msm_fw_set_clock: routes clock rate programming through the
    perf domain OPP path, reusing the existing bus-mode multiplier
    logic to derive the target rate.

Suspend and resume sequences bypass local clock and regulator management
for firmware-managed platforms, as firmware handles those transitions
autonomously in response to SCMI power-state transitions from the
runtime PM framework.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 189 +++++++++++++++++++++++++++++++++--
 1 file changed, 182 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 32b1bcba47d6..498af119195c 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -8,8 +8,9 @@
 #include <linux/module.h>
 #include <linux/delay.h>
 #include <linux/mmc/mmc.h>
-#include <linux/pm_runtime.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
+#include <linux/pm_runtime.h>
 #include <linux/slab.h>
 #include <linux/iopoll.h>
 #include <linux/regulator/consumer.h>
@@ -168,6 +169,8 @@
 #define ICE_HCI_PARAM_CCI	GENMASK(7, 0)
 #define ICE_HCI_PARAM_CE	GENMASK(8, 8)
 
+#define DOMAIN_IDX_PERF		1
+
 struct sdhci_msm_offset {
 	u32 core_hc_mode;
 	u32 core_mci_data_cnt;
@@ -275,6 +278,11 @@ struct sdhci_msm_variant_info {
 	bool restore_dll_config;
 	const struct sdhci_msm_variant_ops *var_ops;
 	const struct sdhci_msm_offset *offset;
+	/*
+	 * pd_names != NULL marks this variant as firmware managed;
+	 * see fw_managed detection in sdhci_msm_probe().
+	 */
+	const struct dev_pm_domain_attach_data pd_data;
 };
 
 struct sdhci_msm_host {
@@ -285,6 +293,7 @@ struct sdhci_msm_host {
 	struct clk *xo_clk;	/* TCXO clk needed for FLL feature of cm_dll*/
 	/* core, iface, cal and sleep clocks */
 	struct clk_bulk_data bulk_clks[4];
+	struct dev_pm_domain_list *pd_list;
 #ifdef CONFIG_MMC_CRYPTO
 	struct qcom_ice *ice;
 #endif
@@ -302,6 +311,7 @@ struct sdhci_msm_host {
 	u32 caps_0;
 	bool mci_removed;
 	bool restore_dll_config;
+	bool fw_managed;
 	const struct sdhci_msm_variant_ops *var_ops;
 	const struct sdhci_msm_offset *offset;
 	bool use_cdr;
@@ -414,6 +424,45 @@ static void msm_set_clock_rate_for_bus_mode(struct sdhci_host *host,
 		 mmc_hostname(host->mmc), achieved_rate, timing);
 }
 
+static int msm_fw_set_clock_rate_for_bus_mode(struct sdhci_host *host,
+					      unsigned int clock)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+	struct device *dev = mmc_dev(host->mmc);
+	struct dev_pm_opp *opp;
+	struct device *perf_dev;
+	struct mmc_ios ios = host->mmc->ios;
+	unsigned long clock_long = (unsigned long)clock;
+	unsigned long desired_rate;
+	unsigned int mult;
+	int ret;
+
+	perf_dev = msm_host->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	mult = msm_get_clock_mult_for_bus_mode(host, clock, ios.timing);
+	desired_rate = clock_long * mult;
+
+	/* Find the nearest OPP at or below the requested frequency. */
+	opp = dev_pm_opp_find_freq_floor(perf_dev, &desired_rate);
+	if (IS_ERR(opp)) {
+		dev_err(dev, "Failed to find OPP for freq %lu: %pe\n", desired_rate, opp);
+		return PTR_ERR(opp);
+	}
+
+	ret = dev_pm_opp_set_opp(perf_dev, opp);
+	dev_pm_opp_put(opp);
+	if (ret) {
+		dev_err(dev, "Failed to set OPP for freq %lu: %d\n", desired_rate, ret);
+		return ret;
+	}
+
+	/* desired_rate was rounded down by find_freq_floor to the actual OPP rate. */
+	host->mmc->actual_clock = mult ? desired_rate / mult : desired_rate;
+	msm_host->clk_rate = desired_rate;
+	return 0;
+}
+
 /* Platform specific tuning */
 static inline int msm_dll_poll_ck_out_en(struct sdhci_host *host, u8 poll)
 {
@@ -1253,7 +1302,13 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 	 */
 	if (host->flags & SDHCI_HS400_TUNING) {
 		sdhci_msm_hc_select_mode(host);
-		msm_set_clock_rate_for_bus_mode(host, ios.clock, ios.timing);
+		if (msm_host->fw_managed) {
+			rc = msm_fw_set_clock_rate_for_bus_mode(host, ios.clock);
+			if (rc)
+				return rc;
+		} else {
+			msm_set_clock_rate_for_bus_mode(host, ios.clock, ios.timing);
+		}
 		host->flags &= ~SDHCI_HS400_TUNING;
 	}
 
@@ -1847,6 +1902,28 @@ static unsigned int sdhci_msm_get_min_clock(struct sdhci_host *host)
 	return SDHCI_MSM_MIN_CLOCK;
 }
 
+static unsigned int sdhci_msm_fw_get_max_clock(struct sdhci_host *host)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+	unsigned long max_freq = ULONG_MAX;
+	struct dev_pm_opp *opp;
+	struct device *perf_dev;
+	struct device *dev = mmc_dev(host->mmc);
+
+	perf_dev = msm_host->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	opp = dev_pm_opp_find_freq_floor(perf_dev, &max_freq);
+	if (IS_ERR(opp)) {
+		dev_err(dev, "Failed to find max OPP\n");
+		return SDHCI_MSM_MIN_CLOCK;
+	}
+
+	dev_pm_opp_put(opp);
+
+	return max_freq;
+}
+
 /*
  * __sdhci_msm_set_clock - sdhci_msm clock control.
  *
@@ -1892,6 +1969,25 @@ static void sdhci_msm_set_clock(struct sdhci_host *host, unsigned int clock)
 	__sdhci_msm_set_clock(host, clock);
 }
 
+static void sdhci_msm_fw_set_clock(struct sdhci_host *host, unsigned int clock)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+
+	if (!clock) {
+		host->mmc->actual_clock = 0;
+		msm_host->clk_rate = 0;
+		goto out;
+	}
+
+	sdhci_msm_hc_select_mode(host);
+
+	if (msm_fw_set_clock_rate_for_bus_mode(host, clock))
+		return;
+out:
+	__sdhci_msm_set_clock(host, clock);
+}
+
 /*****************************************************************************\
  *                                                                           *
  * Inline Crypto Engine (ICE) support                                        *
@@ -2550,6 +2646,17 @@ static const struct sdhci_msm_variant_info sdhci_msm_v5_var = {
 	.offset = &sdhci_msm_v5_offset,
 };
 
+static const struct sdhci_msm_variant_info sdhci_msm_fw_v5_var = {
+	.mci_removed = true,
+	.var_ops = &v5_var_ops,
+	.offset = &sdhci_msm_v5_offset,
+	.pd_data = {
+		.pd_flags = PD_FLAG_DEV_LINK_ON,
+		.pd_names = (const char * []) { "power", "perf" },
+		.num_pd_names = 2,
+	},
+};
+
 static const struct sdhci_msm_variant_info sdm845_sdhci_var = {
 	.mci_removed = true,
 	.restore_dll_config = true,
@@ -2566,6 +2673,7 @@ static const struct of_device_id sdhci_msm_dt_match[] = {
 	{.compatible = "qcom,sdhci-msm-v5", .data = &sdhci_msm_v5_var},
 	{.compatible = "qcom,sdm670-sdhci", .data = &sdm845_sdhci_var},
 	{.compatible = "qcom,sdm845-sdhci", .data = &sdm845_sdhci_var},
+	{.compatible = "qcom,nord-sdhci", .data = &sdhci_msm_fw_v5_var},
 	{.compatible = "qcom,sc7180-sdhci", .data = &sdm845_sdhci_var},
 	{},
 };
@@ -2587,6 +2695,21 @@ static const struct sdhci_ops sdhci_msm_ops = {
 	.set_timeout = sdhci_msm_set_timeout,
 };
 
+static const struct sdhci_ops sdhci_msm_fw_ops = {
+	.reset = sdhci_and_cqhci_reset,
+	.set_clock = sdhci_msm_fw_set_clock,
+	.get_min_clock = sdhci_msm_get_min_clock,
+	.get_max_clock = sdhci_msm_fw_get_max_clock,
+	.set_bus_width = sdhci_set_bus_width,
+	.set_uhs_signaling = sdhci_msm_set_uhs_signaling,
+	.write_w = sdhci_msm_writew,
+	.write_b = sdhci_msm_writeb,
+	.irq	= sdhci_msm_cqe_irq,
+	.dump_vendor_regs = sdhci_msm_dump_vendor_regs,
+	.set_power = sdhci_set_power_noreg,
+	.set_timeout = sdhci_msm_set_timeout,
+};
+
 static const struct sdhci_pltfm_data sdhci_msm_pdata = {
 	.quirks = SDHCI_QUIRK_BROKEN_CARD_DETECTION |
 		  SDHCI_QUIRK_SINGLE_POWER_WRITE |
@@ -2597,6 +2720,16 @@ static const struct sdhci_pltfm_data sdhci_msm_pdata = {
 	.ops = &sdhci_msm_ops,
 };
 
+static const struct sdhci_pltfm_data sdhci_msm_fw_pdata = {
+	.quirks = SDHCI_QUIRK_BROKEN_CARD_DETECTION |
+		  SDHCI_QUIRK_SINGLE_POWER_WRITE |
+		  SDHCI_QUIRK_CAP_CLOCK_BASE_BROKEN |
+		  SDHCI_QUIRK_MULTIBLOCK_READ_ACMD12,
+
+	.quirks2 = SDHCI_QUIRK2_PRESET_VALUE_BROKEN,
+	.ops = &sdhci_msm_fw_ops,
+};
+
 static inline void sdhci_msm_get_of_property(struct platform_device *pdev,
 		struct sdhci_host *host)
 {
@@ -2665,8 +2798,21 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 	const struct sdhci_msm_offset *msm_offset;
 	const struct sdhci_msm_variant_info *var_info;
 	struct device_node *node = pdev->dev.of_node;
+	bool fw_managed;
+
+	var_info = of_device_get_match_data(&pdev->dev);
+	if (!var_info)
+		return -ENODEV;
+	fw_managed = !!var_info->pd_data.pd_names;
 
-	host = sdhci_pltfm_init(pdev, &sdhci_msm_pdata, sizeof(*msm_host));
+	/*
+	 * Based on variant info, differentiate platform initialization
+	 * for local and remote managed resource platforms.
+	 */
+	if (fw_managed)
+		host = sdhci_pltfm_init(pdev, &sdhci_msm_fw_pdata, sizeof(*msm_host));
+	else
+		host = sdhci_pltfm_init(pdev, &sdhci_msm_pdata, sizeof(*msm_host));
 	if (IS_ERR(host))
 		return PTR_ERR(host);
 
@@ -2684,12 +2830,11 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 	 * Based on the compatible string, load the required msm host info from
 	 * the data associated with the version info.
 	 */
-	var_info = of_device_get_match_data(&pdev->dev);
-
 	msm_host->mci_removed = var_info->mci_removed;
 	msm_host->restore_dll_config = var_info->restore_dll_config;
 	msm_host->var_ops = var_info->var_ops;
 	msm_host->offset = var_info->offset;
+	msm_host->fw_managed = fw_managed;
 
 	msm_offset = msm_host->offset;
 
@@ -2698,6 +2843,29 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 
 	msm_host->saved_tuning_phase = INVALID_TUNING_PHASE;
 
+	if (msm_host->fw_managed) {
+		ret = devm_pm_domain_attach_list(&pdev->dev, &var_info->pd_data,
+						 &msm_host->pd_list);
+		if (ret < 0)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to attach power domains\n");
+
+		if (ret != var_info->pd_data.num_pd_names)
+			return dev_err_probe(&pdev->dev, -ENODEV,
+					     "Expected %u power domains, got %d\n",
+					     var_info->pd_data.num_pd_names, ret);
+
+		/*
+		 * Skip GCC clock, reset, and interconnect init for firmware
+		 * managed platforms; those resources are owned by firmware.
+		 * PD_FLAG_DEV_LINK_ON creates a device link with
+		 * DL_FLAG_RPM_ACTIVE, powering on the domain synchronously
+		 * during devm_pm_domain_attach_list() so MMIO is accessible
+		 * before probe reads any registers.
+		 */
+		goto skip_resource_init;
+	}
+
 	ret = sdhci_msm_gcc_reset(&pdev->dev, host);
 	if (ret)
 		return ret;
@@ -2786,6 +2954,7 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 		}
 	}
 
+skip_resource_init:
 	/* Reset the vendor spec register to power on reset state */
 	writel_relaxed(CORE_VENDOR_SPEC_POR_VAL,
 			host->ioaddr + msm_offset->core_vendor_spec);
@@ -2951,6 +3120,9 @@ static int sdhci_msm_runtime_suspend(struct device *dev)
 	host->runtime_suspended = true;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	if (msm_host->fw_managed)
+		return 0;
+
 	/* Drop the performance vote */
 	dev_pm_opp_set_rate(dev, 0);
 	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
@@ -2965,7 +3137,10 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
 	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
 	unsigned long flags;
-	int ret;
+	int ret = 0;
+
+	if (msm_host->fw_managed)
+		goto clr_suspended;
 
 	ret = clk_bulk_prepare_enable(ARRAY_SIZE(msm_host->bulk_clks),
 				       msm_host->bulk_clks);
@@ -2987,10 +3162,10 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (ret)
 		return ret;
 
+clr_suspended:
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
-
 	return ret;
 }
 
-- 
2.34.1

