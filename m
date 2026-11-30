Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022759;
	b=xU1ht+9EIYmbQm3K3CyE/AhPpwqW9kYlYLSCeHJghOAzvt1Kvq7ghCFuNBCgIJxMonVN
	 Y3P75MUY/Vg+XPfNGq1W73WmFWDEPZlMo1IWStrkutFmm5wc5XM7GLLUO1g4Z6d6GaNsP
	 ZE29VmLw9otsSvOxSUc61bXP+dQ/uhAPExbDAVecbQYFWFyAv/BN+X7QKPe/VRBZBtCjc
	 pFU28JNnA1AWZOqaCgpGFWqq/7rlZWjvahHx+IIbaxdoG+gM6L5Y8ugcQI/JA3OyPVkAa
	 WjhUfDHRNrh6rOky/yIfdPG0gVvbnsu149+qRlt1MMmoQZlTvGZuomu3B+vVDPI5FWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
	b=Qttxbp1Aw3Z60J3y7wteqnvj02Xmo3hlYXfsKalj6pYmJdiBbLD9ZTlccvLkN1hzXX1R
	 6sWvEHB+0U8jISAkZdQ3EqSYrF7pOCFzoX8+etDKnx+HSaefBzwyysYN0tIso75hFObYN
	 ADmGvFGbeZD037qvo/kxw7tCitCv0rckguKR8VYTx9yeYlx896ZdXh03eHNUfH1dCBQYS
	 D6nbB9+8gVJyNe67PRs19omrp1bzgk+P/jdIZjZpGZSkJL/yeTywDNtcM51bVwUSDcMY/
	 iB5ZD9iQUnNsn/qbzbLKgDry13oMbAFSBvYNM5B1/eGCgTOZDWx0e7NKh/isOAkFVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KLzqJ/Ew";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJO4Ga40;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A494A606A68F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A494A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KLzqJ/Ew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJO4Ga40
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUti008252
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=; b=KLzqJ/EwGU1818YS
	oQravTHIvj8j/WvlMD8ZkEipSnM+etzkpW/sS4uyV/4em8ExaEJ70OFdroLiGO70
	lhP1SywKMdzN44+RsQ1qJzpvbwvpHtm+eVDZpPl5I0mD3XmYm1rBSlL5+QHe8Dyk
	2SBjCOx5dHtjkAnIoYRigJBKcExMmJmM8m10wwnoeXl9Ai0TbS1e+XRI27IbJfRq
	o0gi/sGt6tDkU+15isGn2UGWZ37pUuaJCbEJbXRugrpADTVTz0WCVkYC/81k0sFL
	rH32Z9klZ8bz+6qb3uRFPmK7COiZzlwQdt2v+AOtQWf25ywn9EO32y6B3sBzhoNJ
	5Xalyw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jd088-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:12:37 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso7167844b3a.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022757; x=1796627557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=YJO4Ga4076E9y5dt212QVyAOxFpdrdgP+DvsuDE0YEgqGmZ4RDcAJGMUrq2LQXq1p5
         N215clbJ30o+l1D9kkC+c2PptV8A3fWHOPIrD3qyOWji7zyvTHVFqrC2su/CnTn15x5N
         i09W6psoh8/sPQNa/bbTDt+j/ZK5bArJ7hAKQT3gNW02sx9Rq/SIfkb8WTbQzwULNdSx
         V0BW7dasAHiMcNIUzkchuUhNqPYoMho7I/mE9liejQt2iHPvMA1EXnsPCMiSj4T1AnjI
         bvH+o6WNlyO0NUUuMC/0tObUsbeE80YZA0RM9V7it7dYvtQ5/SESd1cRvKSO0+XzGumq
         2jJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022757; x=1796627557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=fGMO9ctyy6EJezsbLh6IYyWA6gHSSA7CCTFJQ7/fo70d7DchJHW++dvbOXi1MVfGlk
         1c9zO5jg/tM/62ZkNNa87iIrQD7zmi3HXJF7LsGHzRWtJ4CcL/hosk8fmocUH6HI1ydL
         SYeJKL/aBIiEb0+ewo3wBElOFx6j9ytMJ57ye9mM2wnPe8BqbVCyyLcr2sAsi3YRrFuH
         d4M/QA9tuQPg/UK6PNiwuktkbk6ERixAqyfMrK3oeIbKp7VK0ILm2/I6FEZ/qqOJ7VS4
         //OL/xaaha85EQjmaM0djf0YTyd617mmSOOg/F0BsDcxfCYW+0zvsNMdTe3iYOJA7d3W
         KcZw==
X-Forwarded-Encrypted: i=1; AL+hErHHkkRnZDAr6Ne49dIv9JvxofEmiTjBEL8Sc4D6qPubdgqZUfnCOA0pMG9f6OS4Sd9ssxsrIQ16xT78@vger.kernel.org
X-Gm-Message-State: APuU4Z+i86a4vTvTPh36HQfVBTA19dwpLkr+f1aS7sZ+/ojAki05alx0
	jhlirQj15uhcscSTDoNO0s/vwBqETYzX4LDuDsrSpudHLsNRuQg5mDkCMoluBv4sYMuYlpAXa5Q
	Fsx+l4dQ2orFUhqcgqhAQ4J0b5r5NN/oQy8TtzCC/cYm8JuHWkIUQ+dJQhvMVuYFU
X-Gm-Gg: AZFdTZf0ykJEz9lBVDdMJpGs10S55A+Q8GN+bXvGfzaS1Ls9j1AJ3HvkBbxGbPju5E9
	3KDB9EVYEftgXdjAqDBSTe0BC2ELu73ypFR9X7Td/HL4ToVG8DId7xuRVx8ofprpEF/jtb/fmUT
	/VZagvwZ4hw6w65JfJ7SbA/aBgR0BfokDzvB/p92GbIXooYVNxw6VZbhkL+4x58ONRmX1nXqXDs
	aaZ1WV45WP+vczie5zZMilbNtexzc/9byyv5SijUbMjj1TH2zxrGjpwpT6KFRhfN5eP6xXgyfme
	iYaUPewtBIz3HCJAvKBNHz9gaQB7BmBAEeGAeVbUmckLWbjClGyEoRXOZDkvVkm72D43tEbEI5/
	0kHSA3wktmQiZAC4P6IZAB0RTb3ZfKZRjfSyAZGvJ9Q0so6afu/+ZsGwUaZ9Ss5bDxq65c5SB0M
	fFo1hkb4Wc3e/5UPoG8kH53MLu1TU0XnOtf7g=
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429164b3a.10.1796022757224;
        Sun, 29 Nov 2026 23:12:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429130b3a.10.1796022756739;
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:32 +0800
Subject: [PATCH v2 4/8] coresight: tmc: move trigger_cntr into its own
 attribute group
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-4-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=2246;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MIBfbsKccMiueF3KZvIt5FSi7AzfOgHA8XFBa5M3i90=;
 b=g0tQU9TnZIr3q3+3shpzinhAgTy8cw52gpIPPo5Kd9bxpJ3ABDAn+WADu6pCjBydbNyNhtvhs
 CNHRkHqITURB/B3I7kad/5UHBRqjH5a9uDRYC5jBXOpX+krlt7NrRtr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: WKqPNQ13uYhSoQQ8uZ4TWAoWuCVmc2tF
X-Proofpoint-GUID: WKqPNQ13uYhSoQQ8uZ4TWAoWuCVmc2tF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX2V1NSxTiCsH3
 rgbRbS5yAgebc2eshzEV+iZDNgeTvLur2LnTeVlq3uVPeHV+bO1dgEJ5JazuFyVmTSQPok9Z+7d
 6TVSTKZ9KqWycVj6vcTYJhX/kHICr2W0JSALgZlrS0d1xcp6uCK7vQbvaL2z54GyQD+2u6RtUYw
 VbGN5n1SpDyew2eRYhKlJlYFm3Q7tV1QmZ08JvhviC1X+Uer1SuVS0d1iSotEALv/5NQujcBdI5
 UgqJM46SB4BLwe/Z++b7sduU+ukMvmj5Wwr8o6yVTrjnnLbdyER1KMYSKpFCxQX/Pli5fDVDOoJ
 DpdzCOXr2wDnEQ+nUu8p5LdRMHIYIuXp2b2CeOOzU2qFKOQeoS5fxOmzgtUhH+moGAP3qUy/z7V
 QDDOSCLR6QUYvU81gdI1mP3DbIotMU1tRxepUjsplxcjOxNcKc0lan4B9RusGeFyfX+A9e4fceY
 2vMqfAuyUUi0zRHZyFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX/JhGPlPZrPWT
 j5mwqi1toIUyWpDC7tKNfjALguSDn2qGDfFqZx3wiJidfH6uD2/qKfPTc36lt/kSwV13Xo1CFuw
 iFljaz6k9HxsqUMWOo4qVf83WXLMyjY=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d21e5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DZ_xrzPcl-DwYl4aPPUA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The trigger_cntr attribute sets the value programmed into the TMC_TRG
register when the TMC is enabled, while buffer_size and stop_on_flush
are consumed when the trace buffer and the formatter configuration
are set up.

Move trigger_cntr into a separate unnamed attribute group and add it
to both the ETB/ETF and the ETR group lists, so that a TMC driver which
does not program TMC_TRG can expose the remaining attributes without it.

The sysfs layout of existing TMC devices is unchanged.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index ad2c99eae5ae..2361bb3d652f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -559,7 +559,6 @@ static DEVICE_ATTR_RW(stop_on_flush);
 
 
 static struct attribute *coresight_tmc_attrs[] = {
-	&dev_attr_trigger_cntr.attr,
 	&dev_attr_buffer_size.attr,
 	&dev_attr_stop_on_flush.attr,
 	NULL,
@@ -569,6 +568,16 @@ static const struct attribute_group coresight_tmc_group = {
 	.attrs = coresight_tmc_attrs,
 };
 
+/* trigger_cntr is programmed directly into the TMC_TRG register */
+static struct attribute *coresight_tmc_trg_attrs[] = {
+	&dev_attr_trigger_cntr.attr,
+	NULL,
+};
+
+static const struct attribute_group coresight_tmc_trg_group = {
+	.attrs = coresight_tmc_trg_attrs,
+};
+
 static const struct attribute_group coresight_tmc_mgmt_group = {
 	.attrs = coresight_tmc_mgmt_attrs,
 	.name = "mgmt",
@@ -576,6 +585,7 @@ static const struct attribute_group coresight_tmc_mgmt_group = {
 
 static const struct attribute_group *coresight_etf_groups[] = {
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };
@@ -583,6 +593,7 @@ static const struct attribute_group *coresight_etf_groups[] = {
 static const struct attribute_group *coresight_etr_groups[] = {
 	&coresight_etr_group,
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };

-- 
2.34.1

