Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313948;
	b=Q7xutZHzJKxJDo6FUiW+EgSzO82EQlQ6YNozxwcZBwubOAgCtb8FxFceavZ3C5eDuc7u
	 CeslGGWspi0E9VG601MPC5acaCNzw2IjHoJC3e/XlQfzQ5Bb+6q0CgUo1+nZA/d1HVkhw
	 CLrqbWa/JuX847jG72QNBvG4QiCXxcEfQ9X92/kEoaLzYve0oyhOnulb3E82sitDLiNFX
	 +jIvJbL1FkpjXuB8eZL5bAUOHBa3eK+/EIx+EcVp2mqBs/NdS8z6oaM8/YCw/fHGkKbcJ
	 rKRnRSN8km5NAU43zTJWp8NC6sdFoLCtp33BaHeYZ1O+fclQEgLxwnlHlqevW9kHhiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
	b=fUrEhiXNpK3Mp9e5dKjx9ayTdFW+Eu5vaf+xNb/GdXxROxgN3ng++zPjXm94VOtSL0Ol
	 npVBi7Z5gir8kv3vbyXe13rNeW6NmXgR6j+AYfOnslWV1TIcnXLml1QUrWpqy9BibAb33
	 o0WR90V8be10DKIgRrohe1iSS9ZU5gHoRZD0nxV0eJFHFaxBU7JeLjeHnxnjJu8A9GDol
	 dvvXH0E9ZMK3Q6mPkqYHVY+d5i9CqgM6B3YNnhOzRPGFN8ObSgUETTDXrHM2wSlQaZdqU
	 Vqq7qHfbzkEbbRmox6R0sMvBBq5ptm16idcSP2/elFuzTmCyGQ5+EyctJU0mLVzplyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W83RLG/I";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pop9Sc2I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B204D606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B204D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W83RLG/I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pop9Sc2I
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGusgg665925
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=; b=W83RLG/IAn62Ualu
	QKmj4Rr2MDu/+k0hHFuwVs2kUCLRI/XC4UCi5kah1dZEBiR7ht3X/wMAKoNSyj4w
	/mzRsHpzTiFLtKHywyE7KZ0KD6CuyNkAQDsrgQNsfqYP64A0edBmfmmW7dAHZ1uH
	vzGL9K02CerKgFnCMzLL9mpMJTSG9Au6u1XrB2HHXOtwcoQyncU/0X/5epfHWwR3
	Pp+oxkVcUfVGQPU+W81zLm+LN7m7miPVBb2Jjgan96Zk9I747nv5ZwFHRKo5bc1C
	0arh8ZsU0LNcig5ow+lF5ISMcez2zm1rbEa0PyPrm5wBzoAjNzDVLlf2ZHxtPiRI
	Nks4zQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfh68f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:39:06 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77b3446ebso53147945ad.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 11:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313946; x=1798918746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=Pop9Sc2Isyp9kecK02Q8M2ocwTbXSUGawJIOegXipYXMOLiqIzqLH6Aoo5Vx+6rHDs
         MQUTiUEPERqU9S1+Nq83PnPJtDZnRtvVj4bMfTyU9HZrec1d6hT5i567GxClt1r731b2
         ICuVlLjkhzbMc7HTfdmodMRCl1rGwdEJwpgcGakqLW8whbUtFt8U1fv4ZlRPPZ8iuEUM
         Tm1suXdHe+VGtfKPLeORi/43K/QC6fpacE02vHwh5PKdnFomXDc997alHFZSa2N3CsiS
         pozHTGPD5qO1W8/716aikPzjinkMSNfKKyL5v+hSoJ5s9IWU6n2NJNHNjHrvGpC9QIzI
         OSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313946; x=1798918746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=zzubW54Uu7WZfJPIXJybUL3eHl4zZXX/vEhN34M4cOSAe6MtonbqQku3q5O4IXsVWX
         ZUnejqs+4MNrpShOAPC0yN8C5h08nlbc6fKxkXq+aaF1eHRRzIG2O81fspUMQbQnl3AK
         Xr0Ls5T562+mg/qBLf3sm0w7c+Ty0HwSvS24eEOVFGN0eva/b+ZIpxQ5idffc7qs6CWL
         xlSSrkuwB0gdCTe9G1MF4VWMiaFVUkj29rvoFkB/wcJGvfxzQ0oS8PP1/CADCyCA8U5g
         +BbfpJNhGEbxCrPn8n7ew2KMeyQiVHES1PWjERxZneEcY9oUth0a4okJN1lY8WPgUeh6
         xuJg==
X-Forwarded-Encrypted: i=1; AL+hErHxbCKfKr9LdrPm3njtAKKIWh+E66mEplt5fli18IQhHzWng5nngRrf8RXyw5fmc02wo5Knw3rD57t2@vger.kernel.org
X-Gm-Message-State: AB4q+uGkebk4zKFX5MvjcLEup7EoJLw+2yoPpe0xoMaoE8FGPRMCtdJh
	9T8VlNrmrZ39E2+/b1zf3w4XdiJqYSItNYoFDr87+ConpfD8PYgokTNSTYtxJZrEH46TFYDBc4d
	RC+bdMsx1Bmjo+/b4j3dDkbMwlChYwXiHxZsa/1LFQrI0o+Smq28ZpDJZzZJRgliwJbf1bnMc
X-Gm-Gg: AZFdTZcmJOg+I5udQtZjitUnIob1xPfnmbTbI/jdZLXjt9x+r+ah05jbZMP/C1TtZj0
	Y3oIHlsH2LM+NpHxHL8wksaWe4I61UYYaQa7X8lYKAdGA3nX+DBAIFfs9mgCcYkF9X4cIUZQeyW
	DfrDhCKgjSZu7xyeF85qtEwsn7VqdNzo8ZfkoYX5N1ybDslVhPkEzxiwweNHXbDZeiMrNGxavVW
	pv/yGlK7B92qWAMpQMTZ8RRjBqQLzzqJ6iOaZ3E0Mph1LZKlMJJ6UzELKbO0Ysp4sDZJwrI7OHU
	aPQXnC4VHVUPFKNzRujzw6Pym+57rHItedk6bo1YI2J9v/5OnpKpuggNT17zemEhpTs4Jv4xnlF
	SDGC0qDh66KAbjZlCAZ+7hjifEXth9tr1I/fjZ8nKDYz3+sHPRHRD3ygbqO2tiYRzI8fVM4ebpQ
	JYAXBKJgUWqVQMHlisF8Q=
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr79698775ad.36.1798313946251;
        Sat, 26 Dec 2026 11:39:06 -0800 (PST)
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr79698615ad.36.1798313945816;
        Sat, 26 Dec 2026 11:39:05 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:05 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:50 +0530
Subject: [PATCH v7 2/5] mmc: sdhci-msm: Add core_major, minor to msm_host
 structure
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
Message-Id: <20261227-sdhci_dll_presets-v7-2-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=1350;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=kafvyW0Yuh7TNPPu2tXORrR0yxm515nGGKzp/WQlmIE=;
 b=PYhgN24y48bmJG/1TMQ8dai1E9AnpSj7VnO1N6V02XNcmkari/IYqIRt38aLgOvvij2MljgjY
 dDlbJH2lDRSA80J7mdCxun/CZgxc3OfK2OeGZymm87MmuIF36pdY/D8
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXzZNGUCbSvnZv
 nYrnHUndznLfISV4C5t6sIRPbNfTybmbb5pVEhWYgK8cWqTlvJE2PpNYnOYKLzCParMKk7+oeN5
 o0pjMojL5Sz2eI9ZZuflHUyR1DWKnzpaN1M6jWe5nRgTkpKeaKlIk+fu9hTQcmbzbQAxhBeTy14
 0xLj7r4pdFGD9RE7gwr7jw4MsvQExnYJ+CoN2xp082M27C2QMaIdE9zRDQnb+aWTG5nqHrZrOY/
 fPPBfUahs3/hI4PH41UNEdPmgnocumU4QMLOtQNb0ucLJfzhp+gE6JEV3e1vt1pSOak1HJyigLM
 gsVrdA2SxpVUO3cJO5DB25lyxV5UEA8lhpjC/s5ipmbso9HNxZIQGK80MvyffCAspPwP5U5QAeF
 qKYbSYonWvrgmrbT22FwGVujRohaub9Zr91QuuiCEHd1JVF/L31SCPYy/UIDN3YgcxaATCBKwF5
 XC6AVf31jqINerChPSA==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b3017db cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=PK7NwhktG5IhTMEw4kUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: b3P0mSRiOcznhiIK0QqHo05n1eNKQwnT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX5MfRJG30PwY4
 J5RDNG138yElkNhzNlzzVwUaq8j6Nmjgmo6vA90Ng58rnN72MulkpVtk84bqzoRnj6JUZcE5Hof
 xEF70eLVj2FargMJhWwMV6aaKXQ5m8I=
X-Proofpoint-ORIG-GUID: b3P0mSRiOcznhiIK0QqHo05n1eNKQwnT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Sachin Gupta <quic_sachgupt@quicinc.com>

Add the core_major and core_minor variables to
the msm_host structure, allowing these variables to be
accessed more easily throughout the msm_host context.
This update is necessary for an upcoming follow-up patch.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..364786d95661 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -294,6 +294,8 @@ struct sdhci_msm_host {
 	bool tuning_done;
 	bool calibration_done;
 	u8 saved_tuning_phase;
+	u8 core_major;
+	u16 core_minor;
 	bool use_cdclp533;
 	u32 curr_pwr_state;
 	u32 curr_io_level;
@@ -2811,6 +2813,10 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 	core_major = (core_version & CORE_VERSION_MAJOR_MASK) >>
 		      CORE_VERSION_MAJOR_SHIFT;
 	core_minor = core_version & CORE_VERSION_MINOR_MASK;
+
+	msm_host->core_major = core_major;
+	msm_host->core_minor = core_minor;
+
 	dev_dbg(&pdev->dev, "MCI Version: 0x%08x, major: 0x%04x, minor: 0x%02x\n",
 		core_version, core_major, core_minor);
 

-- 
2.34.1

