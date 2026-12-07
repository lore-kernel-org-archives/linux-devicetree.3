Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666555;
	b=UXLK4P6p1AjdyYVE2HR+k4DU2BDAO8WnKbbYu/d6Ur31By/A2nQrQhkklcztNMAk9hrp
	 BzCURqM1H2DP7rUyYeLCTXXtyYlHzziD9n95MO38UYFExiVzcJyGcGFqTJxgJqoVGtYb6
	 EwZ/FvPEwGwHAEk4sbEa8gin15jTFBP2JONYtrfd5yYDCBGJA0k8gRhEW9fs7PZlFvU9m
	 x3fUIDfdOvPaeRfJzkStLWGbJcfJ+kKIDTNomVoWcK+cTsiqStbDRvLxiPDK1cBa7RKdO
	 GPM5C88ie4SRxL/RbH3z1d5LqdGwhKghNoEZXTxIg5oIrH/rJINosqNmdu+2kbzYGRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0RzCHFC1B6m/E/BP9LDC6pfL6X2m8FgfEIREkv2coNQ=;
	b=yxfmd9nnEG+Ac+r0cdwlu7AaUl/JAAtlFrJvOLlRw8vXrRD5wVxIqQrzW/tfqziOPgUg
	 G3xrdRs8ONOgsy3R4uGyxRnvVFQ1JnRhLBDuH2JpKfwnWEexOFtdOZpgW3t0nkxxStQrr
	 sD+N22yQVtxz6e4LDTUPScggRsvytwb4qUUSF6MACU25Zid0VFRDqsubvF76n9ZD58BUQ
	 7JcM1CogC6zjc+84SaNG/r306eHgh+5mNvP676k42TWUSOqqTRkVT7mykrLjiwunmCI8O
	 8VmfHJ9GnqiO8dsqn94/RC+A5fvqSsIZ+hofGVTRLo7iM9FU21E6a1rn57hOlTOgr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MBs//jXq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HyxHI6p9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9737606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9737606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MBs//jXq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HyxHI6p9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV7iK3215857
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0RzCHFC1B6m/E/BP9LDC6pfL6X2m8FgfEIREkv2coNQ=; b=MBs//jXqMt7SeHyY
	N5SxvxSpNQ1tqCzY0OzDzBvmyn5JyaXJUnkHvqDhE4S//XhW4Hz06KFbpL4g+d13
	AlPhHwz5FB4LpCkOfy/EuwMy9EiC8UjVJFez8RsOqbADE6V70FXJgW0y+GpN0DRJ
	ueJFggsyDZVP+nhS7C9qHDrQ8XrylFN7g8k0dyA+6OEWFYkuY8fm5VgZaIIn+Mrh
	PcouXfqbZvB935XpYiivG1uB5u2HIPTd0QmkHKaHlhACxy6DoiXcZM3qaDBaDlLE
	KCgxeOJFrb9Y3b1sr3Gvc0ydyXS/FtaG16N0iBbfrfH4XQDEB78Lt9z1sDYi1J+K
	pQHxwg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0u89d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:02:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so5362896a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666553; x=1797271353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RzCHFC1B6m/E/BP9LDC6pfL6X2m8FgfEIREkv2coNQ=;
        b=HyxHI6p9rucoi9AHEr4s9P7q5mAidsIS3P5BMy+W1ZiUviSAjNUgAw3+K67E59BZqY
         9vAsrsjM513NWOAAjp6Jp09c0wx9N6nsn/d/mgDLvq4RJkx0+PR8U/iffP5WIY/j1emJ
         MZ0CEz4R8HUkmQo25cHsQyRKKDQ8T59NDyWWDrqEctimi2YY/er3HZ+H4itAmxWMIhmM
         qVfixnoa6BDltpHttIvUrR65JpnkM9GWJZiX+c68oyTceSN7fdtD9gq3hETenuMZsAa2
         D1hhlomw8WggPQDEJTiD22AbVNWeXy0IA54CIhefzN3ypdWbNaXhriV6gSdTy8V6XfOf
         GLXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666553; x=1797271353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RzCHFC1B6m/E/BP9LDC6pfL6X2m8FgfEIREkv2coNQ=;
        b=zlA7rU/yT+FVBztaUV/di6IwMUcBZM0JZRkk7li8DXQmqgdJKZoVodepS8T2/bMwK0
         rcwzvc9wX8rgKRgL5kUuO+BbwQqNzQwqQ3Yd3rN1Z1k3mptnvG+muDk3TO93GNd7Bgn5
         GdA5jixudMnDw/LVNATo+C83jJXhKDu8trH8tNiglyd/6JdtZS9RmYysfBxTPWZpSRcq
         6rCu8sAdctkj/uf+umQ8R1kDGviRe3GCNneMs6Dc0vVoQDYiXpRvs1q5zeBs4eZbNwRw
         Wn72ds/4Z7mGEWmYpiwIUywZSX6X0xV62THW9bRt9KWfOhWgyKQrQOQkmRRuEFOXTXCP
         m/Dg==
X-Forwarded-Encrypted: i=1; AL+hErHCASxADMGnddLGHoGbnFmbFqc6MUUzYAQ5iT5zqxLuxK5kR+bmzpo77wuD5Giovtd9P4rLEj2zmc0z@vger.kernel.org
X-Gm-Message-State: AB4q+uHOToMX4TdcQLknc98e+rTDKRfypaU4/BLFG7Ddcqqg5RbibvJC
	Aer4ePPajoR2LK9bOuO3+Z3ixyItg8UulOfBBobqgZ/YNX8CDgVKWiHtIA90SnpgIs+HbqISOGz
	xXJ55aCfT4/A+uOdqpxjd2fAW2HAwcOsrSpV7qWZgre88BeKfe6uBB1x4AOdP9lna
X-Gm-Gg: AZFdTZfzkr4Yvcwo45thyOdhbNUasiDGBe9fzyEufx5nPhrjyvj33CZUICqM+a9R5KQ
	xi7E3R8x85QqB0GyPQJtf6RiIFvaP7CVN9cxznp1nzDBs/48bwjTeE8lPmEsBwOcEHdcFSidHhv
	3w592fQXiRvWTJ9x9ipJNVRJvqJRT13zHNXis1YIOed7+ZSzyHSVSjZPbIBMeh1gw7TptKtOrTO
	LBCJfonIGN/4hsnrahC7fAe6p38Htr5ZLC79QRZ7PKIzuHrNZZYxurrhbHc2wu40tBxHg59Fr8v
	lHsDwIKKyFB8nCg3LYc37qGUeMPLif9Ai/xHGhL6ZSiCQRNFFg0SC9ogKr8mFlh7RP34lwjbpvJ
	v/PbmCPv9Fj1oc2lmTRamJL8aMBjHreI7kj7nrfxyvWUrmCFE7chymGGQZtVZPDFKdVweQl/v+F
	fNJl4dA5hDrQ==
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b7e56e688emr5131433a91.25.1796666553206;
        Mon, 07 Dec 2026 10:02:33 -0800 (PST)
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b7e56e688emr5131328a91.25.1796666551811;
        Mon, 07 Dec 2026 10:02:31 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:30 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:42 +0530
Subject: [PATCH v9 4/9] ASoC: qcom: lpass-va-macro: Add shikra compatible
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
Message-Id: <20261207-add_shikra_support-v9-4-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=16234;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=h7NvIqF++eYPTpTnww8FdXywFtyvy3l30HxDLBPGwJQ=;
 b=9AV+QJvnj6kFF8U43K6uXQdfd4CCEfazq5VGygdeqUveuO9LSqglxLE5iRVB9p+abjVrEo4ee
 r7xD+YaEwe+C/CkCCxLIOjSsmBM5SjjBfXNEEOihgqLCvt9TJSLrxIM
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX9v1WL6UraXIz
 yKj63RRtEEjdCeOqWfcCpNOR6mpkRShV/ENqFgAvmyztHNMCV/vSvoHH1ydq3CUQT3qf5UmmiVX
 7Uov/fgNolYAqJ6idpsMB0jvuVFip+cxwXu1JqDtWy2myC+95e1koK0Iht59lFBrN3HX40Ch/q/
 0XRVsWWSUc2EZEVSCXAKZ2dV3qKJrLqFEtNmfPRUW3srgrlc20ShPNS9jEf9fURp9iSB3IF6Bhe
 ljyQ8Lv/sRQvuDlws3sUFNBR5CBo/9W3VNDutW53kvT1kavp+Sczi7m6FpKKX0xQfL5wnXLAByh
 dDTr2Gi6/OaQMT9rVKHs4RQmtYf90MslkzccQSulOQ2EVpxvIbMbBbPt4JP4zGgAI18SxkyP/pN
 YAa7ci2vflhj/iw2RYkKUMdL423mRslSu5o34fI9XWuwMVtVW7RrzlXFGUW4fFaU1SsHvOMj6tu
 UMJvZt2VVLq98r86OcA==
X-Proofpoint-ORIG-GUID: VCvbwAnWeRV9Rf3QgsFOiHPmRT-2VHXe
X-Proofpoint-GUID: VCvbwAnWeRV9Rf3QgsFOiHPmRT-2VHXe
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16f4ba cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=h1ge19E7uGdfSa27wvMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX6jbT0qW9Tykn
 jTf5QAHL+7ElNFRLHb8ey/B8ohfFFt0cKl3wjHhgRzb7e1URZekmtfrKnbe7unuf+BwchK47lru
 hv+7KJLCsdaugSs56l/XZn6YLunxgHk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

Add shikra specific VA macro data and register programming needed by
the LPASS codec v4.0 implementation.

LPASS codec v4.0 extends the VA macro with four adaptive filter (ADPT)
blocks at 0x0800..0x09a4 and for shikra FS counter to be bypassed
before it is enabled.

Add the ADPT registers as a separate reg_default array and merge it with
the common va_defaults[] in probe(), the same way lpass-rx-macro and
lpass-tx-macro build their version specific register defaults, so that
the registers shared with the older layout are only listed once.

The ADPT register layout has to be chosen before the regmap exists, i.e.
before CDC_VA_TOP_CSR_CORE_ID_* can be read, so it comes from match data.
va_macro_set_lpass_codec_version() then checks that selection against the
version reported by the hardware and fails probe if the ADPT layout was
picked for a macro older than v4.0. A v4.0 macro without ADPT blocks
remains a valid configuration.

While here, sync the decimator input muxes a second time on MCLK enable.
regcache_mark_dirty() makes the following regcache_sync_region() skip
registers that still hold their reg_default value, which leaves the mux
registers unwritten after the macro has been power collapsed. The second
call, issued once the first has cleared that state, restores them. This
applies to every VA macro platform, not just shikra.

Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-va-macro.c | 237 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 230 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index eb8c07be92bb..4d92efbc0617 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -4,6 +4,7 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/cleanup.h>
 #include <linux/init.h>
 #include <linux/io.h>
 #include <linux/module.h>
@@ -13,6 +14,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
 #include <sound/tlv.h>
@@ -25,6 +27,7 @@
 #define CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL	(0x0004)
 #define CDC_VA_FS_CONTROL_EN			BIT(0)
 #define CDC_VA_FS_COUNTER_CLR			BIT(1)
+#define CDC_VA_FS_CNT_BYPASS			BIT(7)
 #define CDC_VA_CLK_RST_CTRL_SWR_CONTROL		(0x0008)
 #define CDC_VA_SWR_RESET_MASK		BIT(1)
 #define CDC_VA_SWR_RESET_ENABLE		BIT(1)
@@ -155,7 +158,54 @@
 #define CDC_VA_TX3_TX_PATH_SEC5			(0x05A4)
 #define CDC_VA_TX3_TX_PATH_SEC6			(0x05A8)
 
+/* LPASS codec v4.0 adaptive filter (ADPT) blocks */
+#define CDC_VA_CDC_ADPT0_ADPT_CTRL		0x0800
+#define CDC_VA_ADPT_CTRL_EN_MASK		GENMASK(6, 0)
+#define CDC_VA_CDC_ADPT0_ADPT_GAIN_0		0x0804
+#define CDC_VA_CDC_ADPT0_ADPT_GAIN_1		0x0808
+#define CDC_VA_CDC_ADPT0_DH_FSM_CTRL		0x080c
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_0	0x0810
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_1	0x0814
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_2	0x0818
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_3	0x081c
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_4	0x0820
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_5	0x0824
+
+#define CDC_VA_CDC_ADPT1_ADPT_CTRL		0x0880
+#define CDC_VA_CDC_ADPT1_ADPT_GAIN_0		0x0884
+#define CDC_VA_CDC_ADPT1_ADPT_GAIN_1		0x0888
+#define CDC_VA_CDC_ADPT1_DH_FSM_CTRL		0x088c
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_0	0x0890
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_1	0x0894
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_2	0x0898
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_3	0x089c
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_4	0x08a0
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_5	0x08a4
+
+#define CDC_VA_CDC_ADPT2_ADPT_CTRL		0x0900
+#define CDC_VA_CDC_ADPT2_ADPT_GAIN_0		0x0904
+#define CDC_VA_CDC_ADPT2_ADPT_GAIN_1		0x0908
+#define CDC_VA_CDC_ADPT2_DH_FSM_CTRL		0x090c
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_0	0x0910
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_1	0x0914
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_2	0x0918
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_3	0x091c
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_4	0x0920
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_5	0x0924
+
+#define CDC_VA_CDC_ADPT3_ADPT_CTRL		0x0980
+#define CDC_VA_CDC_ADPT3_ADPT_GAIN_0		0x0984
+#define CDC_VA_CDC_ADPT3_ADPT_GAIN_1		0x0988
+#define CDC_VA_CDC_ADPT3_DH_FSM_CTRL		0x098c
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_0	0x0990
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_1	0x0994
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_2	0x0998
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_3	0x099c
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_4	0x09a0
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_5	0x09a4
+
 #define VA_MAX_OFFSET				(0x07A8)
+#define VA_4_0_MAX_OFFSET			0x09a4
 
 #define VA_MACRO_NUM_DECIMATORS 4
 #define VA_MACRO_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
@@ -209,7 +259,8 @@ struct va_macro {
 	u16 dmic_clk_div;
 	bool has_swr_master;
 	bool has_npl_clk;
-
+	bool fs_cnt_bypass;
+	bool has_adpt;
 	int dec_mode[VA_MACRO_NUM_DECIMATORS];
 	struct regmap *regmap;
 	struct clk *mclk;
@@ -235,6 +286,8 @@ struct va_macro {
 struct va_macro_data {
 	bool has_swr_master;
 	bool has_npl_clk;
+	bool fs_cnt_bypass;
+	bool has_adpt;
 	int version;
 };
 
@@ -396,6 +449,53 @@ static const struct reg_default va_defaults[] = {
 	{ CDC_VA_TX3_TX_PATH_SEC6, 0x00},
 };
 
+/*
+ * LPASS codec v4.0 adds the ADPT blocks on top of the common VA macro
+ * registers; probe() merges this table with va_defaults[].
+ */
+static const struct reg_default va_4_0_adpt_defaults[] = {
+	{ CDC_VA_CDC_ADPT0_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT0_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT0_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT0_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_5, 0x01},
+	{ CDC_VA_CDC_ADPT1_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT1_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT1_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT1_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_5, 0x01},
+	{ CDC_VA_CDC_ADPT2_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT2_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT2_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT2_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_5, 0x01},
+	{ CDC_VA_CDC_ADPT3_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT3_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT3_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT3_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_5, 0x01},
+};
+
 static bool va_is_rw_register(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
@@ -469,6 +569,46 @@ static bool va_is_rw_register(struct device *dev, unsigned int reg)
 	case CDC_VA_TX3_TX_PATH_SEC4:
 	case CDC_VA_TX3_TX_PATH_SEC5:
 	case CDC_VA_TX3_TX_PATH_SEC6:
+	case CDC_VA_CDC_ADPT0_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT0_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT0_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT0_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_5:
+	case CDC_VA_CDC_ADPT1_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT1_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT1_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT1_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_5:
+	case CDC_VA_CDC_ADPT2_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT2_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT2_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT2_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_5:
+	case CDC_VA_CDC_ADPT3_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT3_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT3_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT3_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_5:
 		return true;
 	}
 
@@ -502,6 +642,13 @@ static const struct regmap_config va_regmap_config = {
 	.writeable_reg = va_is_rw_register,
 };
 
+static const struct va_macro_data shikra_va_data = {
+	.has_swr_master = true,
+	.has_npl_clk = true,
+	.fs_cnt_bypass = true,
+	.has_adpt = true,
+};
+
 static int va_clk_rsc_fs_gen_request(struct va_macro *va, bool enable)
 {
 	struct regmap *regmap = va->regmap;
@@ -514,6 +661,11 @@ static int va_clk_rsc_fs_gen_request(struct va_macro *va, bool enable)
 		regmap_update_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
 				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR,
 				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR);
+
+		if (va->fs_cnt_bypass)
+			regmap_set_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
+					CDC_VA_FS_CNT_BYPASS);
+
 		regmap_update_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
 				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR,
 				   CDC_VA_FS_CONTROL_EN);
@@ -542,7 +694,13 @@ static int va_macro_mclk_enable(struct va_macro *va, bool mclk_enable)
 	if (mclk_enable) {
 		va_clk_rsc_fs_gen_request(va, true);
 		regcache_mark_dirty(regmap);
-		regcache_sync_region(regmap, 0x0, VA_MAX_OFFSET);
+		regcache_sync_region(regmap, 0x0, regmap_get_max_register(regmap));
+		/*
+		 * Sync the decimator input muxes again to restore registers
+		 * skipped by no_sync_defaults when they hold reset values.
+		 */
+		regcache_sync_region(regmap, CDC_VA_INP_MUX_ADC_MUX0_CFG0,
+				     CDC_VA_INP_MUX_ADC_MUX3_CFG1);
 	} else {
 		va_clk_rsc_fs_gen_request(va, false);
 	}
@@ -788,6 +946,7 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 	unsigned int decimator;
 	u16 tx_vol_ctl_reg, dec_cfg_reg, hpf_gate_reg;
 	u16 tx_gain_ctl_reg;
+	u16 adpt_ctrl_reg;
 	u8 hpf_cut_off_freq;
 
 	struct va_macro *va = snd_soc_component_get_drvdata(comp);
@@ -802,6 +961,7 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 				VA_MACRO_TX_PATH_OFFSET * decimator;
 	tx_gain_ctl_reg = CDC_VA_TX0_TX_VOL_CTL +
 				VA_MACRO_TX_PATH_OFFSET * decimator;
+	adpt_ctrl_reg = CDC_VA_CDC_ADPT0_ADPT_CTRL + decimator * VA_MACRO_TX_PATH_OFFSET;
 
 	switch (event) {
 	case SND_SOC_DAPM_PRE_PMU:
@@ -811,6 +971,10 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 		/* Enable TX PGA Mute */
 		break;
 	case SND_SOC_DAPM_POST_PMU:
+		if (va->has_adpt)
+			snd_soc_component_update_bits(comp, adpt_ctrl_reg,
+						      CDC_VA_ADPT_CTRL_EN_MASK, 0x00);
+
 		/* Enable TX CLK */
 		snd_soc_component_update_bits(comp, tx_vol_ctl_reg,
 					      CDC_VA_TX_PATH_CLK_EN_MASK,
@@ -1558,6 +1722,14 @@ static int va_macro_set_lpass_codec_version(struct va_macro *va)
 		default:
 			break;
 		}
+	} else if (maj == 4) {
+		switch (min) {
+		case 0:
+			version = LPASS_CODEC_VERSION_4_0;
+			break;
+		default:
+			break;
+		}
 	}
 
 	if (version == LPASS_CODEC_VERSION_UNKNOWN) {
@@ -1566,6 +1738,18 @@ static int va_macro_set_lpass_codec_version(struct va_macro *va)
 		return -EOPNOTSUPP;
 	}
 
+	/*
+	 * The ADPT register layout was picked from match data before the regmap
+	 * existed, so check it against what the hardware reports. v4.0 without
+	 * ADPT blocks is a valid configuration, the reverse is not.
+	 */
+	if (va->has_adpt && version != LPASS_CODEC_VERSION_4_0) {
+		dev_err(va->dev,
+			"ADPT blocks are not available on VA Macro v%u.%u.%u\n",
+			maj, min, step);
+		return -ENODEV;
+	}
+
 	lpass_macro_set_codec_version(version);
 
 	dev_dbg(va->dev, "LPASS Codec Version %s\n", lpass_macro_get_codec_version_string(version));
@@ -1573,6 +1757,42 @@ static int va_macro_set_lpass_codec_version(struct va_macro *va)
 	return 0;
 }
 
+/*
+ * The v4.0 codec adds the adaptive filter block, which extends the register
+ * range and comes with its own defaults. Merge them into a copy of the base
+ * config instead of keeping a second static config around.
+ */
+static struct regmap *va_macro_init_regmap(struct device *dev, void __iomem *base,
+					   const struct va_macro_data *data)
+{
+	struct regmap_config *reg_config __free(kfree) =
+		kmemdup(&va_regmap_config, sizeof(*reg_config), GFP_KERNEL);
+
+	if (!reg_config)
+		return ERR_PTR(-ENOMEM);
+
+	if (!data->has_adpt)
+		return devm_regmap_init_mmio(dev, base, reg_config);
+
+	size_t def_count = ARRAY_SIZE(va_defaults) + ARRAY_SIZE(va_4_0_adpt_defaults);
+	struct reg_default *reg_defaults __free(kfree) =
+		kmalloc_objs(*reg_defaults, def_count);
+
+	if (!reg_defaults)
+		return ERR_PTR(-ENOMEM);
+
+	memcpy(&reg_defaults[0], va_defaults, sizeof(va_defaults));
+	memcpy(&reg_defaults[ARRAY_SIZE(va_defaults)],
+	       va_4_0_adpt_defaults, sizeof(va_4_0_adpt_defaults));
+	regcache_sort_defaults(reg_defaults, def_count);
+
+	reg_config->max_register = VA_4_0_MAX_OFFSET;
+	reg_config->reg_defaults = reg_defaults;
+	reg_config->num_reg_defaults = def_count;
+
+	return devm_regmap_init_mmio(dev, base, reg_config);
+}
+
 static int va_macro_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1588,6 +1808,7 @@ static int va_macro_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	va->dev = dev;
+	data = of_device_get_match_data(dev);
 
 	va->macro = devm_clk_get_optional(dev, "macro");
 	if (IS_ERR(va->macro))
@@ -1624,17 +1845,18 @@ static int va_macro_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	va->regmap = devm_regmap_init_mmio(dev, base,  &va_regmap_config);
+	dev_set_drvdata(dev, va);
+
+	va->regmap = va_macro_init_regmap(dev, base, data);
 	if (IS_ERR(va->regmap)) {
-		ret = -EINVAL;
+		ret = PTR_ERR(va->regmap);
 		goto err;
 	}
 
-	dev_set_drvdata(dev, va);
-
-	data = of_device_get_match_data(dev);
 	va->has_swr_master = data->has_swr_master;
 	va->has_npl_clk = data->has_npl_clk;
+	va->fs_cnt_bypass = data->fs_cnt_bypass;
+	va->has_adpt = data->has_adpt;
 
 	/* mclk rate */
 	ret = clk_set_rate(va->mclk, 2 * VA_MACRO_MCLK_FREQ);
@@ -1784,6 +2006,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
+	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, va_macro_dt_match);

-- 
2.34.1

