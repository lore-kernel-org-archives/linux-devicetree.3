Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004663;
	b=KrDzQvPRPEPLFmvq5MPbQAVeh9flabEdPgKiwvaHTh+zhq+JxIMgzUGLp0WkCSFL4AtQ
	 La8szGstNDihmXkvlv6P4i1mPOKSbby4g5EQvbO3D95fYW9wLU5E1/dhCO+5wVKbi4est
	 lj0FVS/NIOHRnSaMOYibmb4No4293m+4CF7o2xMqIMfg5mN1f6UpQAN+gC6H6G2wUkUI4
	 +nS4P7KvP/SryVRZwNjYiQkVpiUV523RYHv9IrMkwcAKk+iNX7VB6DSWfb/yc7k4aPxQy
	 XyJOEGmlZa0JFwRoEixh9RJIi+LsR4ycurT/77hmtFdhRTisnNijwg9j7rRKA5Gx83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=;
	b=PMmrKEURgUu99pi5Sd0hnjbPJKhtJfrLLj8/8VxtyM0BwLfDoTlqFl45D2NimLM0MCxX
	 Wk5REMD1FkVBvALpVpCfe31qxZMmpHNQC1AmMskltmz0Y8pb1miDyxqbWwST8Xd8rhCUh
	 PPyZitwS8DY94ZdhY87wUgno01jWZYfX2rV16/jUIsRQggWCjli4XREON8JbsbcmmtwYC
	 yXIYNucRXZaP8VGBTSgLkLbmwDqWjpJie9yti6nFRdKRYvT6CWVVWT2/kfb0Ah7wBWtOC
	 VM4TFJCo4zJ86VAkRXw9QTrMnP83/MzMEOzL2ZXD6WZUXYJc2OpnjZ8F6mzi5s949hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzAQIayQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1HnTZd4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32A4606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32A4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzAQIayQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1HnTZd4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41JEs1349796
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=; b=lzAQIayQCKGoTbOK
	U5lEHavFacwVVzsuEqTA5HMThGMrXAm5mxEXdN6Sc4HvKT8VB6QTH5enkEJm6nkJ
	KnDYL18fdImb8PQHPDgcPnBh6d7uGG08+/VUXB7iJbzuqmtzQ+WyentO4iyUvR5B
	1ooru/WuzvlAymLke1kOT/Yi1Q/yeHqQBUlWQEglGEoumFCK258wTJbqu0Hivpsc
	Y38YejFK8kuajRz3Xej0HTugBNdT9uZOzoxF3R4nNEOs4jchFBa9ppuwO7PqLl0o
	hQnXMgkTgIOLgKkYBQYn5bXX7LIBrzplWznhrdIynj+zqa5algS2XaOWch/Ijy5u
	klj9vA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9jxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso2440041eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004661; x=1798609461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=;
        b=R1HnTZd4maBi1hslz0gjZsur2G8hTYomVXjuxP2pX6Fe2GlmZesxxbTx6nUYZ96uJ/
         1ACxgC3k2id3OQiF+dimHd3D+Df1OdeJ61f4bn5O3CbkR5k1pVd+mq7T+SfAHLqBb/Wt
         G9WKrbE8odzyTsNejaOgoDOVB2RcNnHGxSaTalP5aiFSRgLwHZHNA+fK/5kUaAqkDN2s
         +tZERkmcpBB60pI95269zSfTFhINtvIJS8TRbGSjZpH07oDGg6+y1/IvirOmZdBsjK5a
         NHBlHrGSqYVSzRD5AqpnamGT9y7pepMLYlzyiNtrbGmfx9D8qm5kWVNgJ2B0JB2Gz2Fc
         ogzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004661; x=1798609461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=;
        b=04EMMeGCrnUwH5LA+ohGl1FJvdeSq4pMiaLZfEqDgjAJTwi8SUDh1tfwDa2HnV7aGG
         e+5bQdt1yvcrtGebRPRMkwsM1udxY7YesIYf/OhxLpLieOeuUJzGTiOqXtmXL3axB010
         cBALY0r/jmE92DlhvDQi7nQTYTMWcpHAR1qC9KHi5+4/8XNr6O/uMpMb+AvXBZkP72fP
         4NupB8URGnfrJdaRv+lR4e9qbgyb78cJ+NDI42MY3WOtsN930NijqR7cig4w+8Mo16r4
         5kXMzvi0oH5yNOgI7ySKtW/E+QZJr8ukdmYKfueUFLa3fuHC930U6iwbC7z+tF4/y2Qm
         tKQw==
X-Forwarded-Encrypted: i=1; AL+hErESyfpCCvx/s2ORwMjmFjTga026lbqMTEhjKAhliZHlrLeEgcri6B905KNStgc7+4tv+kNxba2BAOKQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEloq00cA5oCECsEQUY63Ykfj+tCdtydF12l/bx15dPWXbvga9R
	iayogBQ/7yxIY6f5f8LTrrao9VDCuE3U8YZS0r0O3Dg/PoMuMEfhAhfniDsHNITMeKJBYc+s1aF
	BoN7TesAs3U7froUfmKO+nk1tXHznihvjqjAwLh3Kkob6juyk6lVtzgFeEJv7lzAPzKfVoaLs
X-Gm-Gg: AZFdTZdSeT6bJ8/BPZhBS+5Z//Bjc0oyh3hagB+wB1/4uS1xe0t+thSvz5DfSc56EiM
	aRfkDgpdUmruNFuym52igDqjwTCQkdN3fLPzkdc+z/hSrKFFgK9wXnmwofj4uBDl9rkbqstnSCK
	owrKbvXqQSLCcTxvOJzzOPU/4NnTIrdAfJReVB5hPgqIEjxspIwYLMkXGo7d6JB4b63fbjldgP4
	HDhhxDV1kSe0MHcXa6ojlq6gdxLnVUiKZdafXgQ1VT2KN7PfdBhYRHBvBA3UFu265CxGEM++o9a
	ekL4tN8qXkD/X/dlzMyQGlT8FLkyoG6MykPZM7YneCAiU4KRZnxajisVXEy+DpKjYk9PfFUhjmq
	0O7SYXBPDCQHmn5Mv2pn+G3u3yiKEZXJ/aJ4QeHVqW+t8S6kyxZk1LvQ6xqDaAIp9f+XmNsWKE4
	zhRJ/f4lbr/SkYgWyRB5I=
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr5831732eec.4.1798004660852;
        Tue, 22 Dec 2026 21:44:20 -0800 (PST)
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr5831705eec.4.1798004660331;
        Tue, 22 Dec 2026 21:44:20 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:20 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:07 +0530
Subject: [PATCH 22/22] arm64: dts: qcom: purwa: Use x4 PCIe3 OPP table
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
Message-Id: <20261223-qcom_pcie_opp-v1-22-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3263;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4Y2dZO/+/hCF4EVVTCw2S52Ym9/ApYDXBvTRi22Rc4A=;
 b=6mJ/Y+HN2ZH6CeO03rcBbFjD37Mfa65ZBHBF6m8nsajoE5smFkEbuS8WVrS2OTtWA17y9guWz
 agH3VZmpxUyDkXCNh/R28794eDTPgChLCbA4Wdu9VgBEtfKkQyyjh0o
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: PtON3EDQpSYhmN1DRCu2FhMZ-adYwHQF
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b5fb5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: PtON3EDQpSYhmN1DRCu2FhMZ-adYwHQF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXyZg8YuujlqbE
 6xXNI0u1C8vy1jym4CtIvURlZaRiGrzLnNovbH2fDApyKn4TJLsB6GttPQT8LvXwUa7rYQtbOeA
 x2VgEPce45CP/Cak3IZkLEXbxdCCDIE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX1ITm0dNa0by9
 FZs//4PPdHtCAIcDta6aYctXXuambaR0ZuBoa6CABKe5vrJa6lJTazx42Lp5S0vxMnFjqcbc6ne
 jU8snDhghgElraHzSzUb7lH6YG2OVacktraIYpmxXakjEh6Nl8w/ZS3h3nafDG0TPBWvHHYJv61
 yEaWVPEwW5U77b+vFAnUtMhcSDBu5wQ96yQ292tOd8x3f/GhHtHbTchDANqjrsK24jJ5vNJkz9u
 lxVPKoe6j+MD5Hol6SyzT2SIznTM3yAkz8/gWsUueXo4rkSg7YH6jjb5FrGcHhkbbpiZJFomahD
 gk0zL6Lcz2fYm4b/9lOFfCceKjNIfHNlCUJ1gF82m1WDeWuCuOrLWpPCKngRM3wz1Tkybz9dXg1
 JOe6LBWkzofgw1H0JWNwgbpoRKPwlIeRWftfgIpRL9BAWXUQzRBAGdftDRtAN6dBIFq6b0KAXow
 4DmAl5ogkVjQF2ru0Aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

PCIe3 has four lanes on Purwa, so replace the OPP table inherited from
Hamoa with an x4 one.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/purwa.dtsi | 101 ++++++++++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
index 4348dd3d1dc5..4e76383fab58 100644
--- a/arch/arm64/boot/dts/qcom/purwa.dtsi
+++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
@@ -22,6 +22,7 @@
 /delete-node/ &gpu_opp_table;
 /delete-node/ &gpu_speed_bin;
 /delete-node/ &iris_opp_table;
+/delete-node/ &pcie3_opp_table;
 /delete-node/ &pcie3_phy;
 /delete-node/ &thermal_aoss3;
 /delete-node/ &thermal_cpu2_0_btm;
@@ -218,6 +219,106 @@ opp-500000000 {
 /* PCIe3 has half the lanes compared to X1E80100 */
 &pcie3 {
 	num-lanes = <4>;
+
+	pcie3_opp_table: opp-table {
+		compatible = "operating-points-v2";
+
+		/* 2.5 GT/s x1 */
+		opp-2500000-1 {
+			opp-hz = /bits/ 64 <2500000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <250000 1>;
+			opp-level = <1>;
+		};
+
+		/* 2.5 GT/s x2 */
+		opp-5000000-1 {
+			opp-hz = /bits/ 64 <5000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <500000 1>;
+			opp-level = <1>;
+		};
+
+		/* 2.5 GT/s x4 */
+		opp-10000000-1 {
+			opp-hz = /bits/ 64 <10000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1000000 1>;
+			opp-level = <1>;
+		};
+
+		/* 5.0 GT/s x1 */
+		opp-5000000-2 {
+			opp-hz = /bits/ 64 <5000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <500000 1>;
+			opp-level = <2>;
+		};
+
+		/* 5.0 GT/s x2 */
+		opp-10000000-2 {
+			opp-hz = /bits/ 64 <10000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1000000 1>;
+			opp-level = <2>;
+		};
+
+		/* 5.0 GT/s x4 */
+		opp-20000000-2 {
+			opp-hz = /bits/ 64 <20000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <2000000 1>;
+			opp-level = <2>;
+		};
+
+		/* 8.0 GT/s x1 */
+		opp-8000000-3 {
+			opp-hz = /bits/ 64 <8000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <984500 1>;
+			opp-level = <3>;
+		};
+
+		/* 8.0 GT/s x2 */
+		opp-16000000-3 {
+			opp-hz = /bits/ 64 <16000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1969000 1>;
+			opp-level = <3>;
+		};
+
+		/* 8.0 GT/s x4 */
+		opp-32000000-3 {
+			opp-hz = /bits/ 64 <32000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <3938000 1>;
+			opp-level = <3>;
+		};
+
+		/* 16.0 GT/s x1 */
+		opp-16000000-4 {
+			opp-hz = /bits/ 64 <16000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1969000 1>;
+			opp-level = <4>;
+		};
+
+		/* 16.0 GT/s x2 */
+		opp-32000000-4 {
+			opp-hz = /bits/ 64 <32000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <3938000 1>;
+			opp-level = <4>;
+		};
+
+		/* 16.0 GT/s x4 */
+		opp-64000000-4 {
+			opp-hz = /bits/ 64 <64000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <7876000 1>;
+			opp-level = <4>;
+		};
+	};
 };
 
 &pcie6a_phy {

-- 
2.34.1

