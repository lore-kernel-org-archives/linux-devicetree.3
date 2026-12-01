Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108550;
	b=vU3hXLb09MyuV50lqbSrXqAd01zaXHt8BVQAgDJzW10qrcZJkXytqsSWil42XQLHaEbF
	 tG07KLGl6RcixZeCPcXIntLtJpHknFWPdwE59O9/zdYTuzdUzdosxTEivR6bGNtPLWmkq
	 fHIRwQoX7WJhpJHFzj/WAEpkgkpTZnGZrBAR8EDz6oRuUJl4ymsVyTHmM94/HZrpqCOFk
	 nxNhTnvbMUGIl9mx5I29GqNgdLHZiq+XRXX9K8wPGALsWrBQS/8K4VlYrWqWVam1cmJ49
	 pNvy2l3DSact/Xqtqn1C4nbw4wz4AAOvRG14E0QEN6oALDipczktO/PDR8FoHQ5WI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eR+3MMAgm4ZhCui9RJgrBu6UiFb74rYzdYIalNGCgr4=;
	b=Q3ycMUmgzbB/RhBZet4P+glrdc8ejTR+anSEAmqMTF5o5NoGuVA8nwz8yYEEpp2xzEIv
	 OXxY2rYl0Z2g9SuryTy9HaVfEAMmCEkf3ahzSKX3VS5Ocxv9zLMk1GXJflZmCwggjEmf3
	 lisyVmjpOzE694oujD+z14dCUpc8K3vKgYxp3G4jcPM3/KbjKSFYGDl4v2STbpQuRgy4F
	 /Fv4tmWKroZFfulO/nbocjZ+cbrlHk6GJzv/5QsINvAdKr2powk2OgttN4hBjTINqxIrW
	 it9OFR/GPSzd/19zWlg8Q/buYVhz/jRzxuzsZvMgtcGVmnFM+v9vlGuCTv4qTjDzjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpw2YqME;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LosL82oz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDC9606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDC9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpw2YqME;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LosL82oz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KvUS2784503
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 07:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eR+3MMAgm4Z
	hCui9RJgrBu6UiFb74rYzdYIalNGCgr4=; b=bpw2YqMEd+Jpdki9gqwZFk4aqk2
	NfB7SSPwPqMZ22INgNrkOx7Dy8iXGpsNbU0unByTnqTeHBnRqLj8BEXdedonBvAr
	u98nFzqFKYaYm0sHThOWh5zjYBjLN5kcTZPyX38aC6vrhdriYenezSA1g4zfmmuh
	PLiv0AbxJug5N9GEAQ2fWgU3rSxPaam5GcaJJ0eCK2dMnwlR5efM4Jep8ANBnOQs
	glZFvf9KjifBZec0TuzsWif5RRkpxfcj/7azXy9O79eyBnpPxhq4d5Q8Yki0e+ly
	nfvanvylQ4Y/8BDbmcgtEfsK0ju9FyopvQ+P7FgA3z2Dcl4FeYyL3VROMXA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx2c39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:02:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so70491255ad.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108548; x=1796713348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eR+3MMAgm4ZhCui9RJgrBu6UiFb74rYzdYIalNGCgr4=;
        b=LosL82ozGUHiCzPzsWxp6Y7N4oX8RBH3s6X7rf+UkLVJaNgiE15jfuDLkCEG3KOz0k
         iOuhIdWvhS9qiwAnz/87X4mCBV3OrdtdtGRhi8uAC+Uv5jLGXq3+g8OJDRoNz8Vm8jAS
         SRTxKp09ulbCsJtbH3KcBA94TriiRQOg3d59p6n+dxQITqfugVEU4XgW6LF2czlvyOIZ
         eNKBassRXsO53BM6Nz0StGC0USrRjU/aLNfB3PqNG/tjC2AEaUZaAq6FUhO5N94U8YbH
         1IsTHzb0/ZD8pDfAKqBmoixr8vbleNvJ/gJETwSWcko0HDZD9BSdU8PDqr+yvn9moNZl
         R3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108548; x=1796713348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eR+3MMAgm4ZhCui9RJgrBu6UiFb74rYzdYIalNGCgr4=;
        b=UHguacTWH8WOItXkBS4MYRTXIS7NB33PJAgwDjhJRFnemz9VByNiMoFrBr6iXjyyAd
         sduMxdml/EsQkvjT/Pex1Kg1XeKl0cSouCT/UCIjoBkwDk6z5+iY38mXl3zOpAT9Qk2F
         CQ1VPuS7efgQgxfCvsE/5UXsTtErp6S1t/mjiYfEYOCDLtFkKr6qbOloF3a8XN0fcEQn
         UZaZj6JmMxdDNFyVAU/X62lAO2ntmcYHMmj5ji3Qamf47VORy9h2CEFmjsEAEVsM23On
         gJo5CVgnoFZaPdEBdS0WDYVVC52brsSSvPA9LAeMwRYSbItzYolU88NAdbdbNJICESdH
         /KoQ==
X-Forwarded-Encrypted: i=1; AL+hErH9QtH/Yv8ZUddl+47ixeFT99Llo94GwMXuISiBISuS1YZ+OuLgB9CODYFeaCeNuGCfv7yYkrmpba+z@vger.kernel.org
X-Gm-Message-State: APuU4Z8XtkjtYVyHUcQmaZ3TcxT6Q7tSdl9STZ0QMcIBrUNelKgFZUKp
	YnWV1JgXvjD3P7AJum7w9W9tWf6tjgHl73TEcXjJ/iNMtWT28eAzYzXnRT/M7Sd17j5peuiFVwm
	0ViQcarnzrj46cflC2ExQQGF4IOaBSuV/s2xyFORbauBQskEBBnrwETAPXx4YjrNy
X-Gm-Gg: AZFdTZemUrqYgEMgpF8ls8KDCFcltA+1J5hAyWmtaUVgEGziK8xqo83MNLrEtp6b/ae
	QHLt226xqqb65kkmsBiUcb0W3UZe13XUjt6LgO1ZlOq2h6+ExEfUhrsDldQlMcDijPYw4ZepQo4
	IovoRjAiixDHif3Ar3Gwpi+6Pp+Qw07u40D+/W4c/8sp3/WkNK9uvokhESweqHzyUvX5jNBNr90
	mY3nlF6a8R0mqDeA/EuR51qq8pEfGMs2QV2jrQLqV9hor8b8dzYrvxgwWi73/itzBrqVJWqnEdZ
	ylXe4yLWYTLShabdDXjfnXQllPdDAUpg4JKkAcuBO9Vgor2LKKjI1QMByilYnzFaZBIHVKfafDD
	zmAOwtDCWM1e7RelXfC8oCISdoImXHrPnDTkQRugoFn0z88k0WaY25FrySkntOM7eXPLPiRBtfS
	KNrXJslTeMQkqdUvksoeDg5MnQYDSKjdDx
X-Received: by 2002:a17:902:d2cf:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f03f1767e8mr410673815ad.15.1796108547840;
        Mon, 30 Nov 2026 23:02:27 -0800 (PST)
X-Received: by 2002:a17:902:d2cf:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f03f1767e8mr410673365ad.15.1796108547242;
        Mon, 30 Nov 2026 23:02:27 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:27 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 6/8] remoteproc: qcom: pas: Sequence HPASS ADSP cluster boot root-first
Date: Tue,  1 Dec 2026 15:01:35 +0800
Message-ID: <20261201070137.360878-7-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e7104 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=f-kjWi4VwYE3GG3RzIUA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: eSlBUNVfJFSXknYVnLDq80aKDekC-IfV
X-Proofpoint-GUID: eSlBUNVfJFSXknYVnLDq80aKDekC-IfV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXwOxHGTm+MFU1
 4577xCV9t/bL8YaXsqJTdNaFTUETMHwUn39tkMQka9xDSfopkwqB/8HzJJYO8eFWqM74xzzVPxv
 oPszf2I/AYK03hcESARPBEl9LOOeoHE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX91LqEdW7W2WS
 JG8aBpwVVa3hOkJwbO5JlhPYGopTr13S/eh2/EDvdzaFQPrHNj2hMDabAJHGv/IcNom8JuyafW2
 QMdlyKm4uL7dzPWH9W/C+jmh3FElLZqBykge9P1g6kX5eNqyCGa6fi/y81WqLoiGr4e5ILVCxmN
 m0UVKY0W+8F95Ovsz4cyQ9uy4Y3du3v0KtXj1+uGStnwG9Cr9uWMk4AsiqgrXIQSp08IpP2UEz1
 cNwhwpiCO90aHcnAw9G72wYvHum62zBA2ifh9u5NrkexDKve7bWXdgyeKdE4gWgSZ7QuB+5AZGg
 86wU2Fybv7RewCBeOCJ0hP8nz4dDQRhI/gIiRk9mFEFNJmMd+T3KgwfOCYGOeKIXNum8/QUKym2
 8w8dGPcpbRlgw2dazo1uD5EdOtaMxmdlFe+o80gx1Rlk0HK5R547KHfLfx5Q0cv2uggAVwzzRf8
 39CoCMO8+niJWoGkYGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

The cluster root owns the HPASS resources shared with its siblings and
initializes them as part of its own boot, so ADSP1/ADSP2 can only cold
boot once ADSP0 is up. Booting a dependent member first leaves it
without the clocks, resets and NoC configuration it needs.

Gate a dependent member's qcom_pas_start() on the root having started.
The root being enabled in DT does not imply it has already bound, as
probe order between the two is not guaranteed, so fail the boot if the
root has not bound rather than dereferencing it. If the root has bound
but is not running yet, wait briefly on a completion the root signals
from its own qcom_pas_start(), so that a member racing the root through
a restart does not fail outright.

The completion is signaled by the root's successful start or attach,
and only cleared again once the root's own qcom_pas_stop() runs. It
starts out cleared, so that a dependent member cold booted alongside the
root, e.g. with both auto-booting, still waits for it. A root that has
crashed but whose recovery has not stopped it yet leaves the completion
signaled, so a dependent member observing it fails on the root's
RPROC_CRASHED state instead. The state check cannot be RPROC_RUNNING,
as the root signals the completion from its ops->start, before the
remoteproc core marks it running.

The wait is bounded at 10 s, enough for a whole root boot, which may
spend up to 5 s in qcom_q6v5_wait_for_start() alone.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 87 ++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 0665a9498d07..5c96b2b82903 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -178,6 +178,7 @@ struct qcom_pas {
  * @lock:	protects @members and @root
  * @members:	list of struct qcom_pas, linked via cluster_node
  * @root:	the member owning the resources shared across the cluster
+ * @root_booted: signaled once @root has started, cleared when it goes down
  * @refcount:	number of members currently attached to this cluster
  *
  * PAS instances whose descriptors reference the same qcom_pas_cluster_desc
@@ -190,10 +191,22 @@ struct qcom_pas_cluster {
 	struct mutex lock;
 	struct list_head members;
 	struct qcom_pas *root;
+	struct completion root_booted;
 
 	int refcount;
 };
 
+/*
+ * How long a dependent member waits for its root to finish booting before
+ * giving up. This has to outlast a whole root boot, which may spend up to 5 s
+ * in qcom_q6v5_wait_for_start() alone, whether the two are cold booting
+ * together or the root is being restarted after a crash. A dependent that
+ * gives up early from crash recovery stays offline, as rproc_boot_recovery()
+ * does not release its rproc power reference on failure, making any later
+ * rproc_boot() a no-op.
+ */
+#define QCOM_PAS_CLUSTER_ROOT_BOOT_TIMEOUT	(10 * HZ)
+
 static LIST_HEAD(qcom_pas_cluster_list);
 static DEFINE_MUTEX(qcom_pas_cluster_list_lock);
 
@@ -218,6 +231,7 @@ qcom_pas_cluster_get(const struct qcom_pas_cluster_desc *desc)
 	cluster->desc = desc;
 	mutex_init(&cluster->lock);
 	INIT_LIST_HEAD(&cluster->members);
+	init_completion(&cluster->root_booted);
 	cluster->refcount = 1;
 	list_add_tail(&cluster->list, &qcom_pas_cluster_list);
 
@@ -284,6 +298,62 @@ static void qcom_pas_cluster_exit(struct qcom_pas *pas)
 	pas->cluster = NULL;
 }
 
+/**
+ * qcom_pas_cluster_wait_for_root() - gate a dependent member's boot on its root
+ * @pas:	the non-root cluster member being started
+ *
+ * The cluster root owns the resources its siblings need, and initializes them
+ * as part of its own boot, so a dependent member can only be started once the
+ * root is up.
+ *
+ * Return: 0 if the root is up, negative errno otherwise.
+ */
+static int qcom_pas_cluster_wait_for_root(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+	struct rproc *root;
+
+	/*
+	 * The root's PAS instance has not necessarily bound yet, and may have
+	 * unbound again. Without it there is nothing to sequence this member's
+	 * boot against, so fail rather than boot into a DSP whose shared
+	 * resources were never initialized.
+	 *
+	 * Note that nothing refcounts members across unbind, so a root freed
+	 * under a concurrent sibling boot remains unhandled.
+	 */
+	scoped_guard(mutex, &cluster->lock)
+		root = cluster->root ? cluster->root->rproc : NULL;
+
+	if (!root) {
+		dev_err(pas->dev, "cluster root not bound\n");
+		return -ENODEV;
+	}
+
+	if (root->state == RPROC_RUNNING || root->state == RPROC_ATTACHED)
+		return 0;
+
+	if (!wait_for_completion_timeout(&cluster->root_booted,
+					 QCOM_PAS_CLUSTER_ROOT_BOOT_TIMEOUT)) {
+		dev_err(pas->dev, "cluster root not started\n");
+		return -ENODEV;
+	}
+
+	/*
+	 * The completion is only re-armed once the root's own qcom_pas_stop()
+	 * runs, so a root that has crashed but not been stopped yet still
+	 * leaves it signaled. Don't trust it then. Any other state is fine:
+	 * the root signals this from inside ops->start, before the core moves
+	 * it to RPROC_RUNNING.
+	 */
+	if (root->state == RPROC_CRASHED) {
+		dev_err(pas->dev, "cluster root crashed\n");
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
 static void qcom_pas_segment_dump(struct rproc *rproc,
 				  struct rproc_dump_segment *segment,
 				  void *dest, size_t offset, size_t size)
@@ -446,6 +516,12 @@ static int qcom_pas_start(struct rproc *rproc)
 	struct qcom_pas *pas = rproc->priv;
 	int ret;
 
+	if (pas->cluster && !pas->is_cluster_root) {
+		ret = qcom_pas_cluster_wait_for_root(pas);
+		if (ret)
+			return ret;
+	}
+
 	ret = qcom_q6v5_prepare(&pas->q6v5);
 	if (ret)
 		return ret;
@@ -516,6 +592,9 @@ static int qcom_pas_start(struct rproc *rproc)
 	if (pas->dtb_pas_id)
 		qcom_pas_metadata_release(pas->dtb_pas_ctx);
 
+	if (pas->cluster && pas->is_cluster_root)
+		complete_all(&pas->cluster->root_booted);
+
 	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
 	pas->firmware = NULL;
 
@@ -572,6 +651,11 @@ static int qcom_pas_stop(struct rproc *rproc)
 	int dtb_ret;
 	int ret;
 
+	if (pas->cluster && pas->is_cluster_root) {
+		scoped_guard(mutex, &pas->cluster->lock)
+			reinit_completion(&pas->cluster->root_booted);
+	}
+
 	ret = qcom_q6v5_request_stop(&pas->q6v5, pas->sysmon);
 	if (ret == -ETIMEDOUT)
 		dev_err(pas->dev, "timed out on wait\n");
@@ -707,6 +791,9 @@ static int qcom_pas_attach(struct rproc *rproc)
 		qcom_q6v5_report_fatal(&pas->q6v5);
 	}
 
+	if (pas->cluster && pas->is_cluster_root)
+		complete_all(&pas->cluster->root_booted);
+
 	return 0;
 
 disable_running:
-- 
2.43.0

