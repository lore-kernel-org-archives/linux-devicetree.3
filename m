Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245166;
	b=mcecq6LAvAPldf1k9z2JUvKr1euHKNd49mu9UQZP6jZ5a4WKQyFjS8JECDLOknm2tIik
	 er4dd1OUsXO3YXzp8KkSC1J3SA1eRul8o1R6YPFylZ2eq/HKARQ8Yb5y9lfTA5JoxyY4u
	 S7r1uIlFrmBP4/ILowiirZA5VTkjjPjzIbf4KbdzQl0iwr1IF9niwzCqO7nmb6KhfDTGx
	 5sgiOIO1LbCCd8q6HxKPctff9x737w5E2iUPuz8hP/+LnOZi+Li+HXB0G04mOGzzFU0M7
	 VXZ3AFPGu/GUbu3mU+9wMIYgXnXlGcs3ekY0gTwgcY6427LuJ5agaH5HjviiCOlsryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
	b=5YgjahxjVxZ3NAF2aWhFaP7dvkxL3rtnaRI00/6z+AGL2eorUtlA0yhJjOavmrKVavVw
	 AefT6mmb1Yeb8NKV5w5CfyVpqdEAkNV+9PYe6fjV3TVAdCavtfebO8BfN1kVPy3DjjFxe
	 Wr+4vXBRmbpZfgs+xaaDngqD9ALdSNHs+P+nzzl2aXlgusu5VCT5te72MR2h/bbtl2OD0
	 Hoom9UzDfRY+hMJHIonupKG/YSylpmSL4OrBVVpn+nwVbwLvHk4s6qHDylWCX9KJPiKGX
	 vWzpbgKN9q4gwOristJD5jCA1+2EmBFgLOIbPqD8waHzml6Zxv2jptxkPdcktfPaC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6TBwKLU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6998B606A33C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6998B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6TBwKLU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8WV4154869
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=; b=e0g7uoztLRL3N+zU
	i5ZJPWgmlQENdcwRsRJxHVDiWOy8DYIorEr57v2WCya+GusR2YbEpBau/XBysDvA
	kJkU0dPeA782E4wFFQ+r0U/sF2MiKlPIXEkUWEW73Ry03aqfIe+RNh4MMmO1fANX
	N1+cqJUuBvjX2CAcT63P/lirMmynynKvc12U+baQEj8/KpWuyGAn/CZ+WSktBc1p
	4DR6vWQ36N0CBQizbxim7mdDIGhyDRCOzRErfPXoOZwpekf1Tn26aT7mLaC7hrQN
	gSpd968bRHoRmL4nWbNH3Kn7ZhvBvZ0XtEeeODpA4bSHSCEpKFlZVs/ZhhN5gmkO
	b6GzQQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2geqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:05 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce18f535d81so1252284a12.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245165; x=1797849965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=R6TBwKLUEFv0qrbeOFM/AudxnmDw+zrRCPGTfVyPMlJ8Ic8+1glAKDwZQnIrRPnsfo
         hknGuX4NJc0xbRTissFQj4cor24qHlFPsMzVeVdLKMa588nSQCV3sKPARSV5PjgCblmP
         Mm4zmvdHC6ojsGYNcRULs16vbeGs1NfTxnmZMSdj3WKOpTxp8z9JIKYm1OawF9EjDDK4
         JJuIUGB+PpiYEGMlv/5nEvsx722iBArrS/W8+4e40EWAppjrOsVowqwgs7syHe5ryXNY
         hAc8iw3/aROxTquFg4bCkLPOn+ptbIjOcwiLlLtfm4DbR6vMwVp3+dqCVd4O17hNsQTh
         j+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245165; x=1797849965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=xTfhLkhIBL4Lq6UYCRd2TbljaQD65vbyWNO7G6A5zreu/A2/SiPuzWHrgSVLZz7ye9
         xSJdokLaXK1idRjyQreI1a4X2aVVYeA1tNrjSrkxS2Su8hZZ9l/dwogTF9xh5wKsyBtG
         fHJK1jUhqiVRW2jo7H6in5nao13c6p83ASOEct1+aMG245HrnP68aMNiDYuaZNZZtZmZ
         fXCY3NVuvL9S42bBxUcHsaPptilzhM8Y16pe4dGaNcVHEBG5S+lxRFFwpcI4AG8xsK5/
         NMpxpCS9EUI38GfxIeM+OvJMi/8cpTN+MbTHnx21Kdsh58fpYKrIUqR51iWt19/6Z9Hs
         MpMg==
X-Forwarded-Encrypted: i=1; AL+hErF1OTVrllaYHgBMSjIFUl9w3abE9ovf92Ux895DKTMp00PfZAjvng/f4YbstoGW9kPANt+T1gfK6spB@vger.kernel.org
X-Gm-Message-State: APuU4Z+xThdmvXecG7BXU9aGXHwrTQ0TpaQTBULxDtIALWAy7y+T/khn
	Y2YDDd6lMIdVU9/Z6x1HxDhihiYewt5iH22A5RxhK2udruQ+mu6I8hUSrV9brvT7PviA7q20WKG
	vzrkj2bXiuYhQ/Nj2l2ym/5KbbyMR+hJOuoAU+qwhfPhXteq4kN0K74+AdT24xo34
X-Gm-Gg: AZFdTZdvtryTBn5+ihqxRWqBrRRCR9w3A8SgRBfZ8Xq1PlNgPMXXhStdnfjLCCQ3skN
	5J5hi6Zy2AqrBbjGbsTzTzZqET6uy7wk+oy5WFyxNpvgO01oAPJ2xZKK3tl8EIIcPsGzpHydgK1
	Cczo0uTFfsXdtO0e/dz01gDLrbf3tIvzoBEyJdkxWlATm72SljWlfhiJUJVJFqo/++bVbEQEi7N
	QmZdpUx7/5cpsravlbpozqEEWLxTz31OjCQkDEMLw7/29lcymilBy7AfG83B3rUZE/lMxEWkKt3
	XflgEUnbYkqmbI/InpiLXeJtAHCulf7fqW2/pAsmupSdyBJHxb9M0HkkoHDq4x/QwvVX0uM9Pvv
	DdXBs3AvtNyyHtri0YY1lTX20/Df7gHstbqup67OpvNvj+8DNHuRdCunXdDN4e7UvjgGmiqkz4U
	fwz2HQMTVHz73If5q/+otNQEkhqM4u2sR9p6L0R7L/hlSgj5zSqw==
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341047637.12.1797245165130;
        Mon, 14 Dec 2026 02:46:05 -0800 (PST)
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341021637.12.1797245164602;
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:29 +0800
Subject: [PATCH v25 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-3-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=4932;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=Yge28cDKPCPFpH8kU1rZDRIi/+dHGzJj9r+15dZ1FZc=;
 b=07djllTGCYSqEUc7C6JhyL4JtCoGYX81UH2hFwQgtVj4BGI3vOKunqMZYAGQmErP+dsntd/L2
 8VBaKFCFLpNCeSasHt0X0g6AfImVEIwJbjNJ0Gtwvov9pH5jYUB0QuJ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fc8ed cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: XMnvH_Dx-QPS07ZUHqJ47eF3y3Qs_Cfp
X-Proofpoint-GUID: XMnvH_Dx-QPS07ZUHqJ47eF3y3Qs_Cfp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXxinncC73HBve
 TRx8dCY/Hjf6LM6AyUy+5MkSUzTmLM05N+CrLhNcA7RzGPJiJqkyXPnDyliEXvG8rOF8AAHwrPc
 Pv2tW5t+Ei+IfHPfcm90IxRQtyvOKdREyS/YuBos/NDkJ51z1HA+kdH119qW8/2OPArr8AE5li/
 mTMys3dGds9pie7RjemUL/06Q7UAIkX66kb/o3r3FORoDSJaPgHlW717FfsTxDD+1IJbNtuSEcf
 E98vPtR5JfB9PVGVCD7j+WOKYmp9fyMxQWv6ddjgr6pKPj/T6d7s/WX9aSkV/GCWTbQHcGsCpie
 /3BWKbmn+uXQ7digThoKDMyZyQbI8zEZo7JirqcU4WA3sjF6x5McQ1RRnpWL8p7E9oslmiaajuu
 YgXErq7r7I1/qrsPfocnJPRI1umQcrmJAyj8BSfA04FiycY7JjhEMSkLUoyWM9NxjkV2ugsJWZH
 G8NF36HtdK5nUu/OvHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXwqS0ZFS/oCGO
 cEo1G8s/zbh6ukkGmeXDeCWsZw4DwjorTHSIpyh3hNhtqTr0O3sUGMOuQlMzyQ7bLYBztKkQBSv
 b785qq1Df2ee4FzB/Uj0D9HrYne0vzw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 71 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 75 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 03eead4176d2..774f02898545 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,77 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode, there is no free buffer, a buffer is of the CATU mode, or the ETR
+ * fails to restart. The ETR is left untouched in the first three cases. If the
+ * ETR fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	/*
+	 * The CATU is only programmed with the etr_buf of the CATU mode when the
+	 * path is enabled, so the ETR can't be switched to another one.
+	 */
+	if (!curr_node || !picked_node ||
+	    curr_node->sysfs_buf->mode == ETR_MODE_CATU ||
+	    picked_node->sysfs_buf->mode == ETR_MODE_CATU) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1

