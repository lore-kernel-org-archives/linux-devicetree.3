Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639764;
	b=TN8tZi/NUS9J33eKAA21SpX6tFV94VxIv9028tky1zM9ovJqS8EfPezltrMSdYGdHNmf
	 O2cZ+KyHuOvh75zI+U+PIzo2rhlVb/t7PtcWUBq17NrJ+HjezgzDjBHYH9URYPlHXphZN
	 zkQ6YjxkiXm85w+Pe7NVh5xGlD9HPz1wQsX6FPD2WO3XHTAf1fItO8FmT/tw8M65DmtAA
	 Ti2jBZsbMtPe7x6rZeSwGAlllenf9+faFf3gJqfdb0w+ffUQO6mTElw5yZigyUNwuxYH2
	 E+KLvt25MLTJCZhJUqlk45QkXO7b2rZNBQUwOJJxNrtoGZu5CV8pKHd+ulN7sUnWPfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
	b=RDCvB/42lT+Vnhku3D5noB8UBb0SNGtr/jkGig0X5tc9HOH+Nmm3JJmdrx7Gbupc7jtc
	 7boxtB08Xr0t/fQ8Jr3l9cAp3VDxdKFcgPaNVodfGzwKzg7s1p1wfRTq2cSo04Mzp7soF
	 HuoGhG5aEf4rzTxl2DCH7HFMsDCjvQraE0RFRkPkqZkGwvGxF1KqowplbYuamrNVw6omI
	 AxyY2ZvPIVzUB03sn+OoonYn3mI53WfrtWxC6T/mt7zvZhWow5JLrccrxGsE2ie6GK4in
	 LgW+YEK4d1hmCouf/LBjkPQdL5iwzFj2jcKa4oG8/Etqcgo3OtXiHji+eejyH7Regig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUGyURHv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjJxJ5FV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656B1606A337
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656B1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUGyURHv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjJxJ5FV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQB6g2404886
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=; b=KUGyURHvr03LW2yu
	a/CrA3iPw4ATH68LnQAmWVUe0Ecj5sWFgyp9+ofPASIlWv+ttI/QO9NpEMEQ4F3s
	AwGWXmMkrDNVVfK1tY1JeAyMijCkdiL/ldq1NcaIT2jdyft5i0i/a65nY+fWk4u3
	DE9/8/Gy7o4aSUQRXzMLEYVJ5JKyb9qSSD3yFh0PRSXFP6vJb7KMFokr5NLX3G36
	ECjpSip9PQaRYs8xH3Pys0lveEGPAqOPG4yN+iJAP6mvYBMbiOTxz77/4lIv5UeW
	BoLZLjAPXMgQmQGIxrymFXDCa19L9ADYKjmQxVFXeeIzee3OiZevzKsumlWRbart
	e9xPbg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sa7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:36:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so27689895ad.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639762; x=1797244562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
        b=ZjJxJ5FVZRHvHvC3jWF1QWPrk6EbKbC5ekwGu0JezdP41Hk8jIo0ui/+biCYztn1ud
         38jWGERnCjhhYsGj4ocvhLtWvJiNeE16yf5y1TVwakUFr5yDsiTqKm9KhFASf8uZtYKE
         +/7IQKmW5XqAGgZ5Qs3rQ4/zVCs1Mz5n7CLkzSBqlm2F6B607rpRNS74GS4JNM3sjO5t
         MFx7M8o0Q+5mgyl5TJLubJkRuTomBg4vLsoKuQm417UeMoW8Chz4VLVN0CzR7Pi67XMi
         9GBqKTeW55G6tBsZeUEHZWVg5wFKu6JCHJl1rQDNdgqYF4wMe21yDfT6IoKGUAZP3DSo
         EfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639762; x=1797244562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
        b=y4xZNN6YrGRu9HDVhCxqfe45eR7cHdx56xrn4voH6E6o5vqk25J7EU13Ha6LgfTN9O
         LnA7MPzVpKCtAw2Gq6V8JB79DJGd0mf74R7SGOnsRWVkEYCSyY0GIGnvjlvzuTH18SLV
         QJazoriSaS/lDWOienyfih0bVkBVFP8ACYbHed6KKXsqoXTnsGQ/hlz8lRxt4p0HLnaV
         7WaB29dJfgXLAfZ66PKUAGQnzQljDhU3MJtd6KnOMeSEA/DjVYB08d5cizh+g8tWo4Ur
         w7fGRBQktx65JRXo0Es9DDywfU2Zo9IvRb3oJ+pnfdAGS/R5lF1JrgQUnOQlK441IAeG
         jzcA==
X-Forwarded-Encrypted: i=1; AL+hErFmpFPZ8FhusOY05FUSnFHfSptQMXeOEMLy08MlVzfPGTet3G8QWfdYpy5sSFZ2iV1hapQPDyPKJeJa@vger.kernel.org
X-Gm-Message-State: AB4q+uHV6Uy1u6mxT8DLlAbxECxgETbyd7EME9nTQrwb7pDWa+jMEHKI
	snZEe8FmRhVctY7wC3ooPR3/vKUsAbamcCMBy8YRvTIGazjqzFZ2NTBwIrcmhYL+R8Y/K4wquIt
	JJtH2pOa+FQH+UlRyKTmWBfOLzZed1ilVCqXQ9u+pGg5WdKwo0nEpNYkgbDM3nRlY
X-Gm-Gg: AZFdTZdwemfSQYYQQGhekmtb9bqCV6sRVxKhU68fd+WX/6h1h4RIkhClPc+eIG++C9z
	tbHjJorB6qLjgnOGrvYynmF5RTet213jU9ui3GwJCVcwc8SyvERogJ49IKdZqi5QPrHIf6bjo47
	6q8NO/w0Nl8aw8BebHJE5i/uun4S1upDZytrm2ng3CKMBf0W5oO7Y5We7ddqMd4i1MH/Rwv1Kys
	jfgrcO8lnH7xGjWSnuN00RaoGli6eNqRsZmbJWFvrq4FyHuHvW5iGbW5PqhSQ3SnPBhD/nKGIuH
	aU5gUhqlZGddJsMnuwID9fF2x9XLCCUygepZtFjmVmFzJdA7YLGe8CB03kA9ztaGSyT1rKNyLkJ
	j/DblzUyRxdQXoxJfReC1bDCfK6lDSHd6pCzY14A1l4PilS2F1PBbORu9wrYvFEHw/iYwRO89yR
	+YHUIjNjOoerCwUFn+bvu3op4t5DauBx9Wv6axmfATmmtRekxL9d8wi/Aa5I0m
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr95634735ad.60.1796639762034;
        Mon, 07 Dec 2026 02:36:02 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr95634465ad.60.1796639761554;
        Mon, 07 Dec 2026 02:36:01 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:36:01 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:34 +0530
Subject: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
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
Message-Id: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639749; l=5711;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=3TGVu4BewtnVFpbZefkC+2/ROH1CdCV6sTQT2sT2Ggk=;
 b=0MmKk90juxfrLXl3A/CZLUqD8ppZEIfaN0tRNgpkHzeeGsryfktIMCPTjUT9szYj+JovbF5hu
 jkot0InMjoGCGMRG5oahvSqut7rtTNpjxN4S5qFGvwacrRcqkzHq9/U
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX6k9QJjbz/rv2
 xj3K8JTkzfMFseyqLoJYhP//5WDgF2XeB6bhEBXInzpQ781IIO2ZTnhK+PLD03fIA729/5v2FK2
 8g0sJ0tyNV+0ReWHgpvbCpo/DhqrqrPgtG3jK/TpJmacNT8XXQdyMfhLUahjh9ceoSkSXlmw2Y5
 QR5AGNqYIZ/GckHmvhJC4+WnDKhTaZSBezgCdrgKUJR2dRKvIdBIw/VZpZ4x1P0OBBbbthIvZZ5
 nrLHeEphgqZJfAEp7pQH4uFcpqJ7XQy6ScXvulkZpx/xY9C1kfFHbdvBBVk+YOBL1XjQ+yie4dp
 l1V1Nx1GEup/xukOkOD/Gy0T3INbIuqkMo+QzMXne/ooHCVKgAL0KvT7j38IhSVne93kNfL2YSL
 ic2i8Ic2myHt9TGIQK1PWDvbPn+ArLtbqVjlNHIRe5BzAHAdbo8row7qyddo8WFSR/efyyLfyKT
 DXa51bqgFEnZSLlhuPw==
X-Proofpoint-ORIG-GUID: 9UI2uDOgH3qxMpCCHyxGl7gOFBj3zfLB
X-Proofpoint-GUID: 9UI2uDOgH3qxMpCCHyxGl7gOFBj3zfLB
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b168c12 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ukydbnL9IrNDGH0I4cQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX2IauwG5ycmga
 +nDufZut2zO91itCW4sqc0v07yhbhmCqdWChLkLavkf/LS+ZOFAVZdC0IetVImY/a8zkmwApmbi
 daGbJgAkFiYR9b1T9cr6wz2GN/L7GfY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

Add a helper that registers a GLink subdevice from a named child node,
while keeping the existing glink-edge lookup unchanged. This allows a
remoteproc to register an additional GLink edge alongside the default and
have both edges follow the normal subdevice lifecycle, including cleanup
on probe failure and removal.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c   | 38 +++++++++++++++++++++++++++++---------
 drivers/remoteproc/qcom_common.h   |  2 ++
 drivers/remoteproc/qcom_q6v5_pas.c |  9 +++++++++
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..460e298f60b1 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -237,18 +237,12 @@ static void glink_subdev_unprepare(struct rproc_subdev *subdev)
 	qcom_glink_ssr_notify(glink->ssr_name);
 }
 
-/**
- * qcom_add_glink_subdev() - try to add a GLINK subdevice to rproc
- * @rproc:	rproc handle to parent the subdevice
- * @glink:	reference to a GLINK subdev context
- * @ssr_name:	identifier of the associated remoteproc for ssr notifications
- */
-void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
-			   const char *ssr_name)
+static void __qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				    const char *ssr_name, const char *node_name)
 {
 	struct device *dev = &rproc->dev;
 
-	glink->node = of_get_child_by_name(dev->parent->of_node, "glink-edge");
+	glink->node = of_get_child_by_name(dev->parent->of_node, node_name);
 	if (!glink->node)
 		return;
 
@@ -265,8 +259,34 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 
 	rproc_add_subdev(rproc, &glink->subdev);
 }
+
+/**
+ * qcom_add_glink_subdev() - try to add a GLINK subdevice to rproc
+ * @rproc:	rproc handle to parent the subdevice
+ * @glink:	reference to a GLINK subdev context
+ * @ssr_name:	identifier of the associated remoteproc for ssr notifications
+ */
+void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
+			   const char *ssr_name)
+{
+	__qcom_add_glink_subdev(rproc, glink, ssr_name, "glink-edge");
+}
 EXPORT_SYMBOL_GPL(qcom_add_glink_subdev);
 
+/**
+ * qcom_add_glink_subdev_named() - try to add a named GLINK subdevice to rproc
+ * @rproc:	rproc handle to parent the subdevice
+ * @glink:	reference to a GLINK subdev context
+ * @ssr_name:	identifier of the associated remoteproc for ssr notifications
+ * @node_name:	name of the associated glink-edge device node
+ */
+void qcom_add_glink_subdev_named(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				 const char *ssr_name, const char *node_name)
+{
+	__qcom_add_glink_subdev(rproc, glink, ssr_name, node_name);
+}
+EXPORT_SYMBOL_GPL(qcom_add_glink_subdev_named);
+
 /**
  * qcom_remove_glink_subdev() - remove a GLINK subdevice from rproc
  * @rproc:	rproc handle
diff --git a/drivers/remoteproc/qcom_common.h b/drivers/remoteproc/qcom_common.h
index b0e7e336d363..5d0acbf30e0a 100644
--- a/drivers/remoteproc/qcom_common.h
+++ b/drivers/remoteproc/qcom_common.h
@@ -48,6 +48,8 @@ void qcom_minidump(struct rproc *rproc, unsigned int minidump_id,
 
 void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 			   const char *ssr_name);
+void qcom_add_glink_subdev_named(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				 const char *ssr_name, const char *node_name);
 void qcom_remove_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink);
 
 int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw);
diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index a0807615b0e7..1b11341d69b4 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -153,6 +153,7 @@ struct qcom_pas {
 	u64 region_assign_owners[MAX_ASSIGN_COUNT];
 
 	struct qcom_rproc_glink glink_subdev;
+	struct qcom_rproc_glink glink_subdev_secondary;
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_rproc_pdm pdm_subdev;
 	struct qcom_rproc_ssr ssr_subdev;
@@ -1279,6 +1280,12 @@ static int qcom_pas_probe(struct platform_device *pdev)
 		goto detach_proxy_pds;
 
 	qcom_add_glink_subdev(rproc, &pas->glink_subdev, desc->ssr_name);
+	qcom_add_glink_subdev_named(rproc, &pas->glink_subdev_secondary,
+				    desc->ssr_name, "glink-edge-secondary");
+	/* Both edges share the same subsystem SSR notification. */
+	if (pas->glink_subdev.subdev.unprepare)
+		pas->glink_subdev_secondary.subdev.unprepare = NULL;
+
 	qcom_add_smd_subdev(rproc, &pas->smd_subdev);
 	qcom_add_pdm_subdev(rproc, &pas->pdm_subdev);
 	pas->sysmon = qcom_add_sysmon_subdev(rproc, desc->sysmon_name, desc->ssctl_id);
@@ -1324,6 +1331,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 deinit_remove_pdm_smd_glink:
 	qcom_remove_pdm_subdev(rproc, &pas->pdm_subdev);
 	qcom_remove_smd_subdev(rproc, &pas->smd_subdev);
+	qcom_remove_glink_subdev(rproc, &pas->glink_subdev_secondary);
 	qcom_remove_glink_subdev(rproc, &pas->glink_subdev);
 	qcom_q6v5_deinit(&pas->q6v5);
 detach_proxy_pds:
@@ -1351,6 +1359,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
 
 	qcom_q6v5_deinit(&pas->q6v5);
 	qcom_pas_unassign_memory_region(pas);
+	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev_secondary);
 	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev);
 	qcom_remove_sysmon_subdev(pas->sysmon);
 	qcom_remove_smd_subdev(pas->rproc, &pas->smd_subdev);

-- 
2.34.1

