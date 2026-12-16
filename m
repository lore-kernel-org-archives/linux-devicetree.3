Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398371;
	b=ruFrElxTsWZjnhRaxXfWmXJK1eCmvF/sCZTo1eeXCq3yp3nEMFbSAkTdtG+b4BRZHml5
	 szBZQdPNbz2IwgMHInkDTAzFEWKdI7YnB53mQdiYqFvJsejrh2lVPFfcX6iVBXZ/leJqA
	 LBAyrlJTZcxGgWsKPqIHfsBKoUVtPgrKm2HazKpRuzbHZKlBbLnVSbM85sV4/Ko/ByA0I
	 QRLK47UAVHLgZh1t9acpQ7RybFuJp79ecWZGuAIKbpnRU3Ndt6H2kUNN90VkB5hYOE0ls
	 ocWt5CPR/qbn5jrNFlThkY5KUKUEw1rUCEWD7imUyXMDRRHfcS+ehRXuSoIE4n3YcnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
	b=IALrZiuGELBKbZvEw0MfUis+3Ia3JZo8Q5Y8MQTD8RS+xQuwHiOHH6ycEWD4ERvVjHVC
	 sh2mDqUB2juJAfLqahZb/y/8sSOAKCWERcZrP80lZOAH+fz+e8rE5+A3QfW8A9kWl3WvG
	 d3Vza8VQgJX5HUfNWO4wj5Qbatlm6kiBgSATUcBUeoHBG8ZfrTx4fd21uYGdAuwauUX/d
	 Hi2Ah6QJjj7+JFfK8gs71D+/wUIAf57zKIyRS6EUyuOMxEYwRfe9SGlf+cAb5CsURXpr5
	 eZ/B0xS1VGulSfV6l9t7Sysa/TCATx2hfjxFM4LZl8GxurgZG3786G2nASE6Sm2a3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqP4Yw8e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xl2sgQ9H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD29D606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD29D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqP4Yw8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xl2sgQ9H
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1auY22025723
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=bqP4Yw8e/5Wly2dt
	UTJNCZcivJlNMVXZWq7chdg80Ei+otB/4TaEiyVDSz+/6Fdh/KEj5BYrcnOoJGAD
	KpJrkgU2KTsrsEBOWSH9zJpizUglN3o7BLjdE/vKg1EJz8RvqMOQL10cSK4obcAD
	Qs+MnjWxnkRYS6IXDpIxf/T1naDZ7+0R4KhCQJUZ9Eq2Jcz/tTZC/V7yeH6VS750
	Dm9C2nRftuEoMiPChloc4VEBs4Fbt7zzzXr9MyIa86bNJ8otM132ZAPg4wyrIAzc
	hr0D5B/n+wngFoKUyw7cJtXJswCPS7COGZXTMv88q8GzRnHbjOqo9xM+KNlkMlSe
	xr49zA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4apad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1425735a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398369; x=1798003169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=Xl2sgQ9He3lGne+qYGPHRQH/sqCBEwez6W8ekJDK4HRDyl+vDM2OpWo1hi6fGjnF9D
         mdbk8EwzMgOhQWPJ6a4KFnszNZhLqyY7ToWhI4lvipVnW/lmeMPdtDs3I6vWD+N0wGGy
         ozHJYUgIkmcr3Ex0DpUtjrj8iyhCLzq3485p9isN3Luz6bE/fN40qpk23L2+O/6a7Nu6
         denunH7XCrlax+T8bWv3iUFDMPVo+Vxc2pXixGm1iU3NPqZsMLDyflwA7bQshglng5Dk
         5uxW176z59/IVy3AO2Elx7se/mtM2hbi418IATL/wdfXBc39AjmbwGMwhZSjhFEsXbbI
         Gg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398369; x=1798003169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=CF0k/c+QjjmM0zJZ6cI04U7Bjdibo+BFein5ODqqhYls1VzJLZXzON+t8D2fWEjUP1
         OdCaRS7G8odq2plVVgjmptfEL6K8zUn7knYEUQsCjkh7ZtMvGUjsDdPBNUJh894/cg+N
         S+zh5w/qdkym8yJP78QFh9Dm7ULFg2a/zKbtCAV+8iB9MZEwtUQyHUo8OptvmrSLBus3
         WRDr89AhsXlScl/1NsB+nBZX/R9XGtEpK1YUARN+u/XgUxuCB02WCjFvVxra7cDUK0pI
         XlL0J1ZEkZiSicFAjP7Jg6urXHs+Q7z0pYAxgXc/8Eb1CwAz6YYQUDsqBTdvsPJfGcaq
         y0Vg==
X-Forwarded-Encrypted: i=1; AL+hErFMyNS3F3Y81asDEj4FDWAT3EHf9b+o1tvGfiy95Ms/n6I+ByeYWFDw+NS0rcivJxZGLBiv2bMrDS6c@vger.kernel.org
X-Gm-Message-State: AB4q+uG04LCJGhM+4uh8W0Q2nBOSaVvlpPwAGB7XbxRWeI0x0QJTMCgi
	27aQigZgJnnBtB+f4uyvtJtChNX4uKsBJHnSk8nWF/OJ0z8hC2LJMjaCpub0B7oRq1xmfhhaQZC
	71I/muxgrT724mWamWEzDZbnQ/zFcUgQ4HIgGg/ToFu/Uil6pDINkS5OUEp8/lXR8
X-Gm-Gg: AZFdTZe9AGDK4d+aU6kyfvbH+ifeicRpRFsE7EjgAjaFduAEMJHwacF3FgVatwK1ehB
	muitB7wYCTFi0qKZpLmk249CmdgMh69NEOUBSecn6g+dmZLBLsUveqH8G06H1fnrPWy46gbFs5E
	MGSl4Prw/2bjdj5V6wwMpB7VqtoIxEqLaY/0t+Om0mqXE34p3yQDeQ1Z0RBTexO/zdFVORaQdTX
	vuarN2O/N0QJ1NdnxN3Bv40p1ILtNRDJ2atXVG/JsEy2pwDd2JfBT6PKIb+fz+4Pdy7zcY7o1+2
	wH3eBD9e1cQ9aqkb6l+zr11tFGJ+agyuScQubdz1XYOUks42GeW9zi+5kKIIQbzEmTavQarBs4b
	jVPZTJGQ/se9tVgCOXyWZi9gmdVrBD7JIOrvGSgk/xx+r9jvUkLLSBn6Aovi2FEP1PJNQ0g7NT1
	klBTSNHStG5alTdYLiSYVGBI3PZ3HdV5B5zhg0CGzMYDTajsFsSA==
X-Received: by 2002:a17:90b:28c4:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b94619e00cmr1357399a91.42.1797398369233;
        Tue, 15 Dec 2026 21:19:29 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b94619e00cmr1357378a91.42.1797398368721;
        Tue, 15 Dec 2026 21:19:28 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:28 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:51 +0800
Subject: [PATCH v26 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-1-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=4218;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MLMwyFSNJ+pX2r3x0vrm2f0/gbZzEEvV6rm/bG2NPwk=;
 b=u3LOmqDd4LMOdiOz5wooub/wzTCq9mQYYyqAvQe9W6MVhxeWeYyEoDhWRkEEqEeFJ8TC67Mrl
 ZlN+9KbczXWBGBIt55Fwi04iNYHkvxw19BuhPCtEK6UPv6s/RM5Gnzf
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXzgQSA4vzu1Sm
 VMNkKgLVXdUxr86uBN9NWEzEDg0WgdHiYOBc6g/ikuShoopClN6uZ0vRFfG1eSmOctDtUmko3Xl
 HRXrJfDaQp+mQhqX+Qw2DHwWnVkzRCI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX9xM2m8kAOVID
 EJXbIC/ADWqBI0oZ1BPzvrB2KYxBDdKdxzTADxdbj/1ULHuWCp8DWSpXwi7v44RD30vlGGfXG5B
 5LHOWfSUkGJipLH9HRNXvgzCkPKs963TUqmwOBkZBbAOWfhJUB+KnLu4PgjHYF/+aRt5PQqZTLY
 fOqtiWD0TW9jTR/1pRnfAACm2xaYWAH3fO1jhJhn+L5Q8tBW15fOUJMRRixpSv8mxc1hz20B54J
 6ghCBNQ5pxleXA6jY/qcD4BIcRBbzEBqt8G7W9rvm9eWBblHMOQfORJAw77Ht0xflDHJWTl5UiJ
 lTazUcDu73qfsMaXsLAH+88XTF1pfp3CGZJnQKovD/qZQ1BUpCqXHv2UNL4ej7z5BthXSARRROS
 Y/zSXF0YBxN2ZxVUXDuoyrdUiUrmlD/JJ2IPGh0U54vxVyqu4Z8v4JykMexT3FIEc4JwGd2T0NV
 RSLmWhgWRUISHi8wsKA==
X-Proofpoint-ORIG-GUID: h42laNTrP33-YUaNTkxFgzmu-0obCOma
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b221f62 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=X2OR_xvAb34U3jR-9o0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: h42laNTrP33-YUaNTkxFgzmu-0obCOma
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Remove ctcu_get_active_port from CTCU module and add it to the core
framework.

The port number is crucial for the CTCU device to identify which ETR
it serves. With the port number we can correctly get required parameters
of the CTCU device in TMC module.

While moving it, skip the NULL entries of the sparse in_conns array in
coresight_get_in_port(), which coresight_remove_conns() leaves when a
connected device is removed, and check the port number against
ETR_MAX_NUM in ctcu_set_etr_traceid() before it indexes atid_offset[]
and traceid_refcnt[].

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-core.c      | 27 +++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c | 21 ++----------------
 drivers/hwtracing/coresight/coresight-priv.h      |  2 ++
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783..1bbc863cb4bd 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -773,6 +773,33 @@ struct coresight_device *coresight_get_sink(struct coresight_path *path)
 }
 EXPORT_SYMBOL_GPL(coresight_get_sink);
 
+/**
+ * coresight_get_in_port: Find the input port number at @remote where the @csdev
+ * device is connected to.
+ *
+ * @csdev: csdev of the device.
+ * @remote: csdev of the remote device which is connected to @csdev.
+ *
+ * Return: port number upon success or -EINVAL for fail.
+ */
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote)
+{
+	struct coresight_platform_data *pdata = remote->pdata;
+	int i;
+
+	for (i = 0; i < pdata->nr_inconns; ++i) {
+		if (!pdata->in_conns[i])
+			continue;
+
+		if (pdata->in_conns[i]->src_dev == csdev)
+			return pdata->in_conns[i]->dest_port;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(coresight_get_in_port);
+
 u32 coresight_get_sink_id(struct coresight_device *csdev)
 {
 	if (!csdev->ea)
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index 1f7c5eaf1f8d..d3aea32f822b 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -116,23 +116,6 @@ static int __ctcu_set_etr_traceid(struct coresight_device *csdev, u8 traceid, in
 	return 0;
 }
 
-/*
- * Searching the sink device from helper's view in case there are multiple helper devices
- * connected to the sink device.
- */
-static int ctcu_get_active_port(struct coresight_device *sink, struct coresight_device *helper)
-{
-	struct coresight_platform_data *pdata = helper->pdata;
-	int i;
-
-	for (i = 0; i < pdata->nr_inconns; ++i) {
-		if (pdata->in_conns[i]->src_dev == sink)
-			return pdata->in_conns[i]->dest_port;
-	}
-
-	return -EINVAL;
-}
-
 static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight_path *path,
 				bool enable)
 {
@@ -145,8 +128,8 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 		return -EINVAL;
 	}
 
-	port_num = ctcu_get_active_port(sink, csdev);
-	if (port_num < 0)
+	port_num = coresight_get_in_port(sink, csdev);
+	if (port_num < 0 || port_num >= ETR_MAX_NUM)
 		return -EINVAL;
 
 	dev_dbg(&csdev->dev, "traceid is %d\n", traceid);
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index edec5a7d2be3..fb0028b5517e 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -156,6 +156,8 @@ void coresight_remove_links(struct coresight_device *orig,
 u32 coresight_get_sink_id(struct coresight_device *csdev);
 int coresight_path_assign_trace_id(struct coresight_path *path,
 				   enum cs_mode mode);
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote);
 
 #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM3X)
 int etm_readl_cp14(u32 off, unsigned int *val);

-- 
2.34.1

