Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833776;
	b=ReR6F+mEnobT/Y4gO20+hWwKtk9oorWY3+299Yj4KTieR8Vum5ctb84hy9jt87ahKfi6
	 MCwQoK91rhjwQ2kL2sFcE6IAdTMbT1R94degcvRkrXgMZp0ovgufuq0HnuMIy8OLt6gfT
	 ZidSDlF2mZfrS3bdkAcXfMTUkUVLg8Zq61bg/MxR14Aq7o1lNDKlEWhucw59FxJYs/2mP
	 UAbn4hAlWUrNGFqDLz6mGt+CznQSJqOoZ/4/54wdNlo0kg0h9CEbVC5O/AXMNwUkMKQoo
	 eSZL2Yj0M+hB9ljL2eH1eFrPy4vwtziJBo7tr8Rg0Ngp1IHGf/DQ8c4IfNj6lqL3QuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
	b=aKTUTUv9/Q8H2r9CRFwdeIbmgJzUsQ7EY4Xwjl5dbVUTtmA0g4GQmNUYtY5bfG806adb
	 rQXe2QqRKB8ueSJQ8N63BBsi4a2st1TGBEuKKeWhkuK3K/vnGy/EXSB0ufRUFfNKbHRPm
	 rUV7m54swxG3haLdIxw6ecj4BzGwUB4W6ue/cVcxjyRyV6mBiP84cU2WHPOkgykVXt12H
	 /yn7rZc1tCQKzYdUg6ZQXDUG0O9u5zjmaF4j1hUjy3Ao+CZgo100CJ5UGqLByS86/qv28
	 NcqXgpn8Iq6tKlphaqGK/Op+f3mGkv9092yZmpMqZRW4goEGbenMbsFnusowyur2zLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9683606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9683606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aZgA350865
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=; b=Aqw1lhKwRfBEW6Yo
	Shv7x1C2XAdnvoN3NxiC8naT+ZqwglAvjCIsuhW/s60XvTQbKJ4cf8/cPWuXVZI8
	QVkei03kDPHywGs/pSeVIAQTQzg8EMdlHeYFkxPOGgJVWnGmXaGbXxAM8xEEmy8S
	PTabcb1FDZhSclidkJYGhRPLwzHcbJ6FsVVbAF4KgNhRgtRoCYwOGi3qwCxdrPsW
	xTJ8fhefFs8AqEzqJGjjAzxtV5C1IFEC+QJ1GtDkHoEIEJcziVJaxZD5d8FwvQsT
	nrxhavSDEWxvdl8NhF1yHADybZpmxYH7FwEE+oL5uPGYEWMnrM2oIQ6I0kxSUTVI
	SZv5xA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b324c797so2202607a12.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833774; x=1798438574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=bTU92GGO3VCao3SIEcDyCqRdR32zhL0rV+JsPyLJ1OF5FdStQkLU8f2+HQI0Qvj7Bp
         0w0RbEgd/BsvNWvPngzytzZoS4vu1Zv9gmRcKNwuqQSDbQwMgV2Sfa4ROqC02fHIHkzG
         YLA12FahFZzjsbSyxXfYfpvS8ywHtzgrhGYfqV3nIy6oPWV3WSICsSX3GWL3TDNG7Fyn
         JVELlL+wJloWSotZco/aQJx2L3ayCa1k0+JXVuLbL2/TVnwv3OtSNI/6AgzWwok2CRjV
         BsdbRMsnuJAegYclQY0SGPkAAEv1SNepFrnAHouZcc4YAqux2GV982/G8YWS/sBh3o1p
         kSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833774; x=1798438574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=1ajUD1rv19v7iuVdamcwm6o+jvYvArAbgqiIJoDu1UwwQYipxiEapshG6nwrbGNVnq
         mpOQT61ENzEnUOMXyM3+lpopNNNk5/NNUd5G2kF5bPgWShrQrG+3iLCZj++rkWe8+2P/
         X2zLnySD+g7AwMtv7d3qzui6xXEZ5lO8+iBczmquIOAQ0T9mCe/uptRQc9z96zZ6xpsv
         PFxQJBaOuBO2Tkw/eMi+aDi7ajsRbHE9JIhhHc/d997uM/Hr+93aq3Wqn6VWNtvnXJnT
         ZV1+jpILE1q1yuYusJwB7cRnH6M7Ae5H8cBe/GGzpF1EGZJT+jejojxg/fwTb9h390L5
         A3aQ==
X-Forwarded-Encrypted: i=1; AL+hErEJXRLgsMPC3AGHgwr8CwzqXv3e9B4Szpc/+KlSHAkkKqOQKL9KTQX5INyCQLYrYM6sbgJPruLVrpBL@vger.kernel.org
X-Gm-Message-State: AB4q+uErSaHFtJ1EE4Xn84W3eNiE6V8S5Zat4n1fDvNgNsJGIaujeSwP
	8WNd0KvuAOYYX4j4W+YPTBbLCG8ehCkChLFXx8g80TCJSQAhvLcCmu/V9RbmveGCU+AtiWJAkHe
	MRUZABsr7ltm+urvgZSCvD7fb7kjIs3sxbjrV/hbZkNOvve67SUkiJGTQ33W4fr/Q
X-Gm-Gg: AZFdTZdR63uaNNNVnrG67lu0mrmB2jmRaXlw6lrBbA66T4gYdQ5CwZYc2jvGq8PMjWT
	RC4PvuRLc4XgE+nYrAOh+q4q9n/dKs0LV/KQz6aVAcfaPoWTJB9Yo/gqH/2g1BONR5z7J/eGZ3r
	NnbwjXj3Lz1n3x+u29SSDa9u2Eew+SUaIKUPMpKZ/biDsZDh+6WovlUmdRlHOxscTmUFwtL30Go
	Bo8y0UkWuh6yszwLqZmqpcwtpILw9oyFEsZR0JBsTAO8g5UQwRYlH80B59iytu4Jd1PpdTeb3EC
	5uXxDhmQZksqmM9x4o2nWgt7Jf91qnBBSSrHWvXoJaHRoPX3+PG7JyV5S6LSAWD4y5QdP4PVqVw
	RMzO0uUzfMI57Gk3tln9Hq+Y/mZEbn5Qh4xzWa8uaAOoYQqdqoS0Y9ozEIeXSkYyHM0YbEgj6hQ
	6WU18pErgo
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47106095ad.18.1797833774453;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47105905ad.18.1797833774013;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:08 +0530
Subject: [PATCH v4 10/14] arm64: dts: qcom: shikra: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-10-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+5VHK5sr55uH
 ztiZJTp6sxYH/DOVulPgwhH2jvX+h9b0mQdhBs3eCGXrKoYnZEZfCOa8SsMrHKi65ewlidtTi4E
 O/aGGXZJPfEsQVIfLJq1Urs4JZnUaRQ=
X-Proofpoint-GUID: IlxXXgUXU2jKrJ8n9Q6CdQ2qbsdHER3S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1a/ck7b51yse
 AfGcPvskc3E6ix7CRWkeIUWCzrkGns52axLXU6FStKSc3ObGVOZxA/AkumWoSCPdW3eqHeVFI69
 rgUfbZcdYjhtTeIYKjMg/uSBHJtqeyy8FQyJXp2PMT4xZeysnRfaWUvjv4hPivUqHdyobfEMtSA
 cdZhC9BxqQS4XXVTGvZbiczNIv4f3N92FF8+0d3clC1sEl0N7fX+DYBE39rnFAogbPzD4Rzu8jk
 8aBOxVmCOKgrlsJJHCV/aS89bVx2s4ru64C2mzngpFgwp62T29MraJRjqhjxU5+notqK7retnNv
 ELaPVEfC/wtP7m5a+If0+RgIUlVSYdloTw6Ha8lcZyxUgIz7MQy6Ddmqh4TIWvLEsInFmFmdKBs
 9af22vv9iynKio4EOyvSPYGiquGnz5eHkAqwwqCW+pWuQ6ZM3rcBQ0ayqq5U7VgGVF15iEclCp+
 lhVC8dASe8YctV7i1Vg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c42f cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tsJniCoxF0iYytplHVkA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: IlxXXgUXU2jKrJ8n9Q6CdQ2qbsdHER3S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Shikra.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio87. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..ba44059d4073c48d6b73e650c60b44d927317c17 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,13 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio87";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
 		};
 
 		pmu@c91000 {
@@ -1306,6 +1313,20 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		gp_mn: clock-controller@4713000 {
+			compatible = "qcom,shikra-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x04713000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

