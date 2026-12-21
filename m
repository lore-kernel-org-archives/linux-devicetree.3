Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826910;
	b=f1ItBFoJI+jf7224/GX5CUG1yDsJkUQM7Fn+Lr5/5vacXdeLuasge7gNTFJYmZqJwGTz
	 cBUQQobl7vYpfS/GH7BDzK03QqwQyHHdOSV7o5ufrYQNBvMZXbxvLhGwFhJAyjGF2KgRt
	 IaPh6RlpNtccvZ3yCx5efOg/4T9ecOB3wd9yy1zXTl6P+8l/pC7nY3T7TN1LEGxQ094pB
	 vAQHr1vamjnTa8aLAwxP3mh2i/RXdIZNNSZsNNsrVlxD0FrrLDgEbtKkf18zsZzEXP1Rk
	 n6oYPpdflJOkC2J/9gafKMxOIV+sYJbQYn0r/aQpUbGhd7gSUC7lR7CjptNWaVBnbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
	b=2MvlawWH4J0v4ItCMiQLtT4xJAmoayHDV9lvyolcRoIhsCDGzsC19YlPztgEXsjLFaJs
	 XBC8gGDjJF9IzcfTGzrRjw0wBvOe88QyFUX10Lc454jDr3mzcRHDpBrby/MANomDfo+z0
	 c1pf2M9JEIeY+ZjRlSSvXTXXFG6pudTz4JjiR8cqwjvKOUWR6E16LMavfsg/1bAOkW1qk
	 P5SvgXwqzkAmAEJhGegegVB+6ZttvsNUxYQadYbdT2UdLfpsyuU+XApLB6Li+8JcXo0S5
	 GAsYLROIBmMg4HKGAXxMIAKqRhkk6Pws90J5G4mBYN2P75aHF9AKtWTXGa10iUjmWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH3D3doP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RO+TEUPz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A9B606A339
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A9B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH3D3doP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RO+TEUPz
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v8Z53192898
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jOBqatvgVJF
	5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=; b=SH3D3doPfXngUviS4Aj3lmqpmEQ
	+PownxnNUnjzyofKj8GBpqG939V3v2DRXfNB92qK74jbAqcaueswBF6+10o86yJA
	qhGtWpezH5muXBvj5ru/L04DEOeFMC0IwOPgHgPn7idZumWbtD13B8AIKBrE0srT
	CebZjxP1Qd+fly5WbeBOwbWcdbGEnqpykwcrcu+7+9PdpVnMWiMoZy31U96IIYaW
	5WwvHO+rO04WDp90oFRQ6UxD1r7xqUOq/LlYRjb8p0xVxOMfFJ6k6ZTP4VPw8i/3
	uJEk8+EJUl3qVa57fewnMQdmQPKIEivJRnbo5hbKeIWIeFoCk8M2p1TT0fA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nvycv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab915dc72so1031892eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826908; x=1798431708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=RO+TEUPzgsHSxCNIKcZNsLGPLkdzW5BLRNy27GkHAZaFWQqsl2pARmZ8pFbtaabkfL
         vye3Iv5uzrGluNKMQgrCkGWYLxQ4b3t66WgK2xneWK0HfCqmHFr15PPJuH2vJAfaFm7V
         /7hFAbcaNh2ye5EFJ+0s59XxrX+L2LH9ZDh9flI1NWudFiKAAY2EEf+CLQMQmuNAkmY6
         YNC24tu8LTvLGb7ANPiDzVfTqhqxJYDx9Adf4/xykMglj/nOLSyfTpDqeqB01LCb+1bW
         Oge6GjOLzryjCnqWO6Q7uyCRMqTRn79Q9iX4iGQM+z3lwU2G+GoutefEAQvspfjkHgG2
         Fwow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826908; x=1798431708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=QdOCr+2TGeX4nfJokCnv1+FLS+9O0aF2guqtMMEnZl+j4Y7/tNwSSc3BDE5ODr8KFR
         ZXPvDNW3JxuAuIg+LxDbm8h/ak2PJZWZdr7NTEt9N486J6XMW3tNzesylvvtZlA22qII
         b1wwMAJc5pD9ZQvGnvb6fMzPYPv7Yh4ytj1Jf347f65sfSEW1mzv08bUz+W8/Vbt9S/d
         TQQh0UU0Vj1lR7sT7+LiTd0P9JJukrUs8I+ZtqBhhqLd2VHU+WXhpca3ZN2F7k/4vutE
         MhuofRZFS2zakCV+t+rsHK4xhWx2RfW+gI8u6KfaDV2ScBgmlk2BtN9JtXVcW6jCYFFh
         VopA==
X-Forwarded-Encrypted: i=1; AL+hErF5RGLwOsIVpfbX5R2UnSpMscEYaBVXjq2Fv+wdNLRHn+vaU1QQLUxQD/yw5NutnURpfCKh1P60PEIo@vger.kernel.org
X-Gm-Message-State: AB4q+uH0999a2EeSQfNL/SZreJ4ht+HD5FjFyGXQE0DNrOxDFHVaVcT3
	OfdQHMA2AMU6K+YFiwJ6TTSY6z/vhp2nWrcvB1dUNhbMfCen1vrtLXVjxIe6VGY+QoJ6Shrx/I/
	JEehmOrooVugtI9oW5pD7AXuSqs8sc8MwQdEV0omRuYEjSeOPqzV7ItlbFUo1ee8p
X-Gm-Gg: AZFdTZdkjkZFCN2ceI7J706n71oVfpdWp5Xtsa7EZajBK+C8TedHdWS2mgm7Xjh6RvF
	hUOuCO5GB57NcUaUPWteL7htJnENKlsJlvzNbtruRUMRcuR6baEkwrl5fk8HJ87d2jwknYx7XTc
	UAP5NlEAZI9u/DL58cxFud5Bx2R53i39ffMnzUbBPbPUou/g2IOrvNUQ3s3wqNWDvqSk4E5gdXf
	PBi1HUUInMN+3VVtZZVDJKsT03ZnwbG226Ay+63JGfKl/jCxyZIn0Q5GaBeebByeMWvgXn+HxBm
	1ORNVDxES4M9aKRblI2QoOAhFUCQVBBzWsqD95PfPwftnUf1ViKq0SRpTXzHrc3AQ/m/yHNRehb
	nVahxzNG3gHwYbc8wDjXPAmL1o8slPezwyEgcrB2dbiIGxK0gaZl0AXCDzFeert+g7mb5hmkAcA
	nfP6YK7lUkVDUwaacgsJRq+AYxatUXNip7pT1hVNq1pDs=
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9188873eec.20.1797826907568;
        Sun, 20 Dec 2026 20:21:47 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9188852eec.20.1797826907110;
        Sun, 20 Dec 2026 20:21:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:46 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:21 +0800
Message-ID: <20261221042122.589741-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28a95c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=szzLRETWmFZf7GmZ5yAA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: DQMPlYJBuI-DC8AkT2eYzGM5Lp4O0DJu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX0lnZpw1S/K8s
 C53psf4MNksJn9qN05ktPIftxwywOQTXC7mQ+UtLP4Qq0zbEmPZptIrCyAk1k6ySsuZevwV1uau
 ZtqZAe1XF4cbZA2mVS55MIHUYUVO4O/briie01sYCo3zdyuG7CZGWimGaeUxRhkOiV6sP7xAFnp
 7n0hOaUyHf1S2t/rCZGMRHokWC1r6qvTg4DEbqJz5FpfTF6oQsyQuTGjdNwNjm1lVMDSHG9Ruqy
 SnVjAn8RWNwdr8rGjU0AU6C1dj9uqlaLzkG/vOfoWheK7SZkLYID8L0yuwOd8OnST4CUJTWAChE
 4f7h5GaROY/kejE0Kn1pbdf9Asq1021jmd+zCz+o2ENpnQOUvttetnHtkBn8e9OqZC7PsGCAPj+
 e2+n9A04KimGgkeS0LpIo2b+4uAuJtBHiIPExJ+3GClcOSkxbr+0GT9+UlMlz3ioEpPt8ou0HtW
 Pfdx0nubdrQfEIdB+hw==
X-Proofpoint-ORIG-GUID: DQMPlYJBuI-DC8AkT2eYzGM5Lp4O0DJu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX9W+WAOMWs4B6
 jWVEL5ZFYUFnIDHb565GJQzWGZpXo2HHuhQFrXtxgJsSynKhY2vHB+YOVuMWiqF/W/cGCZRbkb6
 PKX1kt85eAIUWmTRDQpa3z3C43xo0c4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..0edc7adae13e 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -802,6 +802,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

