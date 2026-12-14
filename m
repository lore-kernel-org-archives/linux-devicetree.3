Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260306;
	b=1d9WJoK+aMFzjq0qvnH8SbH7BcCKwQK/rwMptseYyQaOfQu3xDt4FbWq9bNKkJSaGKKo
	 dVWXteZxQWZ+SWrEBR+TiZNP/OtVO8BdEPUGtTbLctTL1VrDh0IKSayyl0ULJTNeCd7C0
	 2EmC3Bs+65PBuqmrST6fxBMPFvV7fNnz3Go2oTyS9P7u70c9HOaqlKCATSAsOWZkC5li2
	 BSgAiDzFtkQopfJLv/TDpR/nEmjHVV/T8ALPWf9ulskUubBfOBiZscIUVtlZW19W+tyG8
	 RUUy8mTfw6P9KNmDuBMFtKTdcq9PCOrmRK8TMq3vX/6rvkKu1M3EBZiuq+Yf2sqnBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
	b=Ckp8qXGiWMfetAmjFQhJ2d2yfttTZa5cTf6HBy2JqYUS/W23bb61iF71AoLJ6hHIbELD
	 f2BwxTCe+Att7PdmiqkEs9j7QatQiEDv8i6/jF1xq2JmT0m/Uv+cVdHf2yVtDn+55k7xp
	 Cyy+hEBukXYU1b5Ka7wv0YO81HDTax4UddUndjAutU7s5FLBCoPQvVKCD8QWVzyINuY+Q
	 GB1/ORVFU5cmyZ9nqC7OJOXzkekMUD2dNwOithvG/MXyRqla/TMsw7zkDQkKjRB3aRZZ/
	 V0yyOkUJvWVJTZoKQ08MNoJl1ZHmzobLMbOzCVVqqY1vaRjbIK/KnRhKwDPehu/Fy4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2UqldnY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5704A606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5704A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2UqldnY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqTu1411780
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:58:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=; b=XYYvlPlFmwMXW3yL
	8CtCfQ0E45OTe6duaKEAqHaT7Ymak4GyLQjlzIPK5OyrXJHM9utzl0hpyVMGlMcI
	IRqDn432qt7HRZG1N4IF+xZUxdTwjf8OsCMEkZjnxoqZlCXGIXFTQT+yQp9oUU/6
	r01vMYsG/8nstphAoTl6L5XI+9ywxfGpmGZnIzwLjFeYV9/DojnJ/KJxW6tXEltO
	6d9iShfUExIBVCLrFUIxlqIDUdzAAZO+uomInZqorK/Nfq2k/4IBE4LhjxV7iiC3
	TW/prZ3OalH109Fde4DtCFzqn+1K+5l/8axAhu3rQqfdEqCYONLWyCuJ48JLdjsQ
	Z2hang==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grt15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:58:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3220063a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260305; x=1797865105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=b2UqldnYP8/AnvAxRal88oE8Maoj06XtStoJpeYV1MnmubjKan2ML4yRtRyn9sgQyp
         zhF4gj1RniGCcGfzWRDAbr8dbAo/E0zT27QjtXS295ScXl71YyqqX0FxxuouNdYgwaXm
         5bS3iq/ttSvruyR5wZ9SLzjoD9HjOv+tsGaXxOVsXSohfEtzVaszUFJt/7cp4bnzbQ8T
         8Xorr0IsriFJuJNxgNMPmMDdr4jFUcgUvxdp/iSFNckxSRfBhjtkbI04b1+XpQ58JIVK
         nNfC+BROatLmo3WqsGe1Pe17ly38AFWIafOZNrzMDJJupgYRounl0yCadyglWjBUytr0
         zt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260305; x=1797865105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=AKiOBujk6aZ+rLkwPOB7vx0wGYI5KB4QbGKDyKTuV0Qsp2FiIfNahVVmlUy7/B7PLE
         dnTIyn2Dg1rtNBQKPPvExy5WB9XMxhGP3kVfhJvvIW8d0Gl5BF8rGXF8JG/+9DxHk+5W
         uSu6RaAJpAR1PpTtuIXADL+HHbNPT1g5Ht5MWSYdoj/xYBzxNSb3n5AgwFpVNBLjPk7E
         kNJ7I2t+QuCTbmISo+DPrVkVRTcQx7IRxkL1fCsohnu1oI34zoTDXrPHYK0HywvPDsTP
         VflmVD3llPnA0IXQa0buVw17OqYMAlNm7XcTIgeIJEuUwW+1N9IZYWNSmZItpXfYaVjs
         P5MQ==
X-Forwarded-Encrypted: i=1; AL+hErG9tufYuVSpZj8pxH/PsHvI0GDhGze9OT3SDdkvYMvkuDHZjuhgu8mSNgE0Xb9/yGCeeaghNwAIaMnV@vger.kernel.org
X-Gm-Message-State: AB4q+uG/D48W5nJd2kDpaZ5lbyoytxeOQChc2I4Cclngklyn+O6/pd7f
	v7ICHi7L6zpsJQ6I5DO1qIGqHLIhehddI6xmMStj14zR/RgLNRtqo0do/HxbTjyBlnHmFn2bGVh
	3l+tRggNw3Mfj8y+FaLhPyvQFVn91nmVshCNFHf4z/5ugG/7XbeIBT7bLwhd0NXQx
X-Gm-Gg: AZFdTZd0A649LIGeCcVwenYJTgGLiKqdX4exggjcDRKObX0uHNTNxQDxLbUH+8DjUzC
	cd53VbI2sVDtDXVyt14YywJcEx9R1+F055MswT7pL4d66gZKfiGoRheDbERw4bKl2WCmxLYhOUq
	GrJ0mKc52EuyiV7aSzL3gXS1QnecNStAooAdefrWf7ARi//GAb+P+lOo5IyVrbQ14vYcA0ApQMo
	gMtwjfh3XPswz00s1D4w1dNAFxj3HJ1G7Izy188YcxFZSzb/40uFY718KqgeMwGQ3YyZ4FfSST5
	Ymgn8A3nEyWiMwBJ1HSOKa47e+Wm/Eo8Hrm4ANLvyilV85YJQCoxYaOVWg0rbL6YyjyzhibYUb5
	MP9tQOjtrneXWeGG2J5DsZ3zBsbNyNjxZLw92np6cfU3uySW+iA+gyORBb4BpHLONM24bTpvNbO
	zgKTpdD9I4NCCzdSsGISyYPn3ns/dEtAHy
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125093a91.56.1797260304936;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125069a91.56.1797260304383;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:32 +0800
Subject: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260235; l=3525;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=lfaFaZ1ZmuoCYCoJBITcs6RxBoQBGwuWNk59RPV/34w=;
 b=DXd/9BbqGwUbf5nsXhsRSRiLdoY7phl7BRltjsy+pJfba7er5Qem6kY7ydnjfw3LZoseFF5aM
 sub/lri/h01AdJUvUlKrvUAE64ox5F6aikPw+ci4wLCQPSyKwyisQxz
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXz/+eoKMZKkvw
 /68iN+5/A0ST6pIzo0Leqzdt1GdQZj1T+RvJZ7/JewBlejtA2pvlZhYZ4YkPSWe6U0E8RdhmKn5
 FFAz/D8X+RVVkY8oAmhYp3Vs+ykY7D7qXrs78gBEv+p3CNrY/mi6N3O5svHIWHwtQ006ChX1cnz
 iBCGotDfrMKVJKYZ7azw+RD7eXpVqkhaa0qBM4rHib6Yx0ijHb6BoGiFUEVsgFT/qBWQdNys+VY
 y050xhpDbQ+wHOmMZG4ekRFV7r8s/JEsXVLXz/3mPHaoZFoXhRBTSUti1VImyMGEEuiimeS0vuv
 BlsHJOV0bhxQuFt4L/2sOrfDV+nC9ZWykmXo6GC19OPJ9tjLk97Yk5rP6pg0zVto2LaozTRtShA
 dlBTlpEG34bpkgRrJVlSkwjn4vWvll6uHMLiA4ljPs/ad7zDzEILd9UF+YMQ7kSXcNvAyZ4ZCB6
 ffFh41+CX+KJtSt1uqw==
X-Proofpoint-GUID: y3kh1yeN-EqbBW2aMW5UySkWjcXXKavs
X-Proofpoint-ORIG-GUID: y3kh1yeN-EqbBW2aMW5UySkWjcXXKavs
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200411 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=YM9RNYZJZtWq5EK5GGEA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX/fulJV/D4Ces
 73RbvrhRqJIMzxUI5PWu4yY+G3fr5ngBKa+VQ3cMHwcIqgjibjmwNTHNHJmICTcllVvH7qnUBqr
 WV0JstFtyS53YfaQlMraniqxLqPhKTM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: Shanker Donthineni <sdonthineni@nvidia.com>

The MPAM DT path only handles cache MSCs. Memory-controller MSCs
cannot be probed yet.

Add support to discover memory-controller MSCs from the device tree:
derive the component id from the NUMA node and create a 'memory' class
RIS, and treat a memory parent as accessible from all CPUs.

Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
[ morse: split out of a bigger patch, added affinity piece ]
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
  for component_id and compare against ~0U; drop the arm,mpam-memory
  handling (a phandle to an external memory node), unsupported by
  arm,mpam-msc.yaml ]
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
Tested-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bc8d45a3a392..51cb7e691e1a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
 				  u8 ris_idx)
 {
 	int err = 0;
-	u32 level = 0;
-	u32 cache_id;
+	u32 class_id = 0;
+	u32 component_id = 0;
 	struct device *dev = &msc->pdev->dev;
+	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
 	struct device_node *cache __free(device_node) = NULL;
 	struct device_node *parent __free(device_node) = of_get_parent(np);
 
 	if (of_device_is_compatible(parent, "cache")) {
 		cache = of_node_get(parent);
+		type = MPAM_CLASS_CACHE;
+	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
+		type = MPAM_CLASS_MEMORY;
 	} else {
-		/* For now, only caches are supported */
-		cache = NULL;
-		return err;
-	}
-
-	err = of_property_read_u32(cache, "cache-level", &level);
-	if (err) {
-		dev_err_once(dev, "Failed to read cache-level\n");
+		/*
+		 * For now, only caches and memory controllers are
+		 * supported.
+		 */
 		return err;
 	}
 
-	cache_id = cache_of_calculate_id(cache);
-	if (cache_id == ~0U) {
-		dev_err_once(dev, "Failed to calculate cache-id\n");
-		return -ENOENT;
+	/* Determine the class and component ids, based on type. */
+	if (type == MPAM_CLASS_CACHE) {
+		err = of_property_read_u32(cache, "cache-level", &class_id);
+		if (err) {
+			dev_err_once(dev, "Failed to read cache-level\n");
+			return err;
+		}
+		component_id = cache_of_calculate_id(cache);
+		if (component_id == ~0U) {
+			dev_err_once(dev, "Failed to calculate cache-id\n");
+			return -ENOENT;
+		}
+	} else if (type == MPAM_CLASS_MEMORY) {
+		err = of_node_to_nid(np);
+		component_id = (err == NUMA_NO_NODE) ? 0 : err;
+		class_id = MPAM_CLASS_ID_DEFAULT;
 	}
 
-	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
+	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
 }
 
 static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
@@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
 	} else {
 		if (of_device_is_compatible(parent, "cache"))
 			get_cpumask_from_cache(parent, &msc->accessibility);
+		else if (of_device_is_compatible(parent, "memory"))
+			cpumask_copy(&msc->accessibility, cpu_possible_mask);
 		else
 			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
 	}

-- 
2.34.1

