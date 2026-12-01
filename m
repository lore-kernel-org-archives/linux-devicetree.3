Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108533;
	b=QA/bb/SpX6SHJ/0qjd7khG6jJxjjvZX2k8bysIUeMcVdXIJSRStViCTtISJBFQ79lSiw
	 ai3a4AiqwCD/Vulst2QllLxa5jtwBHgCY906chZmJbw61rmrSzwlyRKd/OM2nodMb8ha1
	 f87Ac6BClhMMnhRakiFNdiKXwwQ+hYUgWsWQe1lPordhWrW6pUWtKcT70RuejcbdPDqdA
	 KK64qFYtU9IZTE9wCpv02o9QMJpaGgY5S/lgLyvDSAkN0/Giy+7YcyXlbDqVmgFwP2Pi8
	 zleQK8vm0J2mZVzw2BKL8zRhLx26KRMdFgyas0IJFr0pJhQppntvLJFguf8vqYfIvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
	b=5F7IY7zoUP2M40EHxi0O/7p3xDxKYVuDoYxAujBMPtodWuZVicV2BsTUFXFxpka7wv9s
	 Un9++erhB9umTNh2pqhhEmvc+2wvoxTN8B44yb4bcuSx2bC5C8GVkO4G/xedo6tqQSvki
	 KcIfissOP8VyM1YLuAPpwLKJxnVIW9IbByT5k+9FeltdnRxC6sUo8BxkTUw4mahcbBgBQ
	 vi9Okca8+Zos7yUP1eCR8Z4JNBg5PU4bg0iIZX4WHyAfwEu/zooxL3e91YpNZ86riAcfw
	 t/SIRauCBxTCRC7sFBwBittIX00keZ+ckHGtWaNxDTFyRC9LQaOFz0Rrcbeb0QQwu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E83606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E83606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KvBS2580267
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 07:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eXV5hQzho7v
	STHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=; b=RIWksqwx9U5NrdBzb27MD6BK3Ui
	FBe2wY+PS6a2pPNOVlMlOXKH1enk8C4eKs/fDg/bMDTN17bWuAtypvf54s2i338W
	c62JvIHG0nCHNDeQV22aJ4/RydlsLtqky6u/fg7cN7aP9kd+gC3W6wWt0sXmbccy
	3BAsOYDdLEKe/7h6XoZSJ6THjrY41A+jmtRLNe1PZ909z2gP3mqktaIokXVq+GsM
	YECpyJOt9wmZUXNUtSDin6kz5eatNkrB0j15DAhWjACTC0ARP41CBGmPF2YI5PcQ
	Wyxl9c+9aDv9K79rgOtnIEaRagw3m75KsWMSbCyzkAngFOr7o7SCZQKi12w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k37b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:02:12 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08196b148so87147955ad.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108531; x=1796713331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=QPFkR8f4KtaGrBjD+OcqJQ9qHH9xLcfeKK8p6SDIfEYOD4GFgtAIRfEZRJG1idS82Z
         MYAGKqoN6khlYc8/BguCZjxjjZAdIo+ADuhs+Rw8f+9f3drcHTp08oRbG0JC+HE+Nq5R
         Vz5MbpGHo+PwG4UtAOrJUU/9xxpQfNlhj/0rHF8LF/sR3Lg6h2mv6e2SEScnYC6ZsAW3
         3ZZvCsFk0msI1DAABmucf9bnzHgNTAuQGa7tDajlclTlvZZ19swHbfxIjNnGOyMriWxD
         4cbUDsvIkuqU70/mBpPHSa4q29PTj+P0CKDU8g1Emrla1S+O+EohMUQ0th/qN7tO/p5c
         XdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108531; x=1796713331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=HScO2I4Ghf6iDZY2ATqnreyi1xUj+0YacSAuxqu9OOdxNxw2RPb19nyr/0hSs5wFwT
         +BIkiVhK3xsMzTNLfrY3RJz+oFmjAc2TCE2KToDZT2Koy7ut1hViNmjII8kCvuIy5Sgs
         jQRLanAcSRIWtOOEtDgF210QAbK6BYx6ZPVAb8+3YpATXdw4g7Z90wXNPzE2HHqfT5ct
         i3aP/SitCxUiROwONhKFO9xIaEsEELtbjqU57dY7JMi7i8jPXxAORO2lBH8fmr+t5dsU
         ppOuv27eoHxJMJe2oFR2Aswd4vqpzvkqBkaYoqh64KAXnClV3/k7ijsVJmrPsT3raB/1
         5W9A==
X-Forwarded-Encrypted: i=1; AL+hErHKv2vLnzXRypL2AMsdDj4tKUmZRaKrDx1NWiBTXn3TMs7XZoS1y5rIvQEycbpWWpW3HOW0bgmDmVeK@vger.kernel.org
X-Gm-Message-State: APuU4Z+52X2nMEucRjSIFbkz5OrAW57/35i7BQSo0FLgT7itIX472MH5
	hcMMXct3qWEfGqHTzqCW6i46sBjskHvq1LSy554EzUbArtnOB9eCsXf4bpujZvYlmrtWfA+nrNq
	e/gQCDgZVgJQS++KpLugIkw7MbuNpZEG752jt0RczDAqnXY0mauxwvcWk7NB6/1Ts
X-Gm-Gg: AZFdTZdkul6U824L0FaGmdq2O56y0YMtoJRn3WJcl5juEiDjvmu2WW1nEtq0PfM6eZu
	Koxj5ZVeoHPqdjQ7TG4Y2albxE7b4lKGLuMEAUAZvZ4CVm9t52FCbnc4VVsquD09jSZSSSmUX6H
	jCqz/BdqVlI0RkiCGMTGblxbrnrPECOwNfgdl5lbB1OSYbxNp0WG8j7OntULJ1BoxUxqr0QlxgA
	OiiM7S/6xt+n973YpEMLWhLm/0VhHMDSR8Za/E6k1512ksdoaghtJIjoWkIKDum0Aj4fZp424qh
	t4oNTeD9Lbewi+rCLY31T5xSmS+0mwSdufdsizmvSrJn6nw9VIoXb06XAI6uE54w/P/0LCLro8a
	KdXBSXKDXVcNdRfE/hpsJ3bTatnbIsaBMzy9HrF011k8SHYJ95YKqlQ4+nXr0eX93n8t+E2ANY4
	3xqwPj9UznQf1c8wwbFAPEPeyYIwQbie0/
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384850015ad.28.1796108530763;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384849595ad.28.1796108530260;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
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
Subject: [PATCH v2 2/8] remoteproc: Add cluster field to struct rproc
Date: Tue,  1 Dec 2026 15:01:31 +0800
Message-ID: <20261201070137.360878-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: YPXzwlwmKrwHSavjWZ8s_QwfTkYhvNHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX94LsVSmobcpK
 OxayZSzR4WkOEjZLOjhTq8G95C/AcqbzE5FxUEWgEl1kwhNw10qSlPUSAADHOPlPad8D1AtDWWM
 UknbWxLGksPF2Y53GTvTSlQgKuYARql9j/chsna2gqMMRQFdK9WXpwc1+eBodn/keUhOAxv6rmX
 Tftr9VtpS6d9ItQqtI5IftYNSX65OtJ4ozW5pAqOI/ym78ZRd0fvZfnisMnkoh3Wow6ag5DiHff
 btCPc6e0fwdgpQadWq/qVGc8D++3XBvJEo++p+0p7LN2NYMiQ0Y4kpHRmGhijvqqEbEkf/eZkDf
 BTsxXsakQtdEbxg5wuJFj8ValI6nVpQ6RQ4GmUw5JjFwQx2klSf6V23pZSm4jukNgZ7cFflmGjq
 Ib4Vm6HND28nH2Dp/Kk7CHGwQLTzV5szzXgIbTtihJWN316IhLE4qkbaRt9IETEIsCv0xiDkj1O
 OEfHZzkpoCmS6teljDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXxDBxL4CrrPix
 iOdLYhiKm54zQWYNwZKOehemusQvSy2M1cDUpBycEE0OfRHeP4ZledMqhF1inc19H1AsfS/6G1N
 NpxslWABVGrGueP/ZnYbx4+sgu9nYFg=
X-Proofpoint-GUID: YPXzwlwmKrwHSavjWZ8s_QwfTkYhvNHq
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e70f4 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=wfuvY1oYJVSYwsIiQWQA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027

Some Qualcomm SoCs group multiple remote processors into a cluster
(e.g. Nord's ADSP0/1/2, which share HPASS-domain PLLs, AG_NOC, RSCp
and other resources owned by ADSP0). Firmware on these clusters cannot
tolerate the peer-shutdown notifications that qcom_sysmon and
qcom_glink_ssr send between independently started/stopped remote
processors.

Add an opaque cluster identifier to struct rproc so that those
notification paths, which live in different subsystems (remoteproc
and rpmsg), can recognize siblings in the same cluster and suppress
notifications between them, without introducing a module dependency
between the two subsystems.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 include/linux/remoteproc.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 165ba8fc1d88..5fbb9f69afa6 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -263,6 +263,8 @@ enum rproc_features {
  * @cdev: character device of the rproc
  * @cdev_put_on_release: flag to indicate if remoteproc should be shutdown on @char_dev release
  * @features: indicate remoteproc features
+ * @cluster: opaque identifier shared by remoteprocs whose SSR notifications
+ *	     should be coalesced (set by the owning rproc driver), or NULL
  */
 struct rproc {
 	struct list_head node;
@@ -309,6 +311,7 @@ struct rproc {
 	struct cdev cdev;
 	bool cdev_put_on_release;
 	DECLARE_BITMAP(features, RPROC_MAX_FEATURES);
+	void *cluster;
 };
 
 /**
-- 
2.43.0

