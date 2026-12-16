Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423986;
	b=J90N1d0n2FLBM6C8p9BYUlKzTOxAy77AiomSKb7ZXBhiUBzqIVU8jBPx5IcxwE5olVg1
	 +/IuVBugZhaNtedU7GNqZ0P7b+Vop+DG+TL+STsrDpj4kN3Ew0eGaa/2p6020kd8QhNNu
	 gy+JPZh0UhF4ipPdKtA7SKjJdjCnFaJLLBbwnjp9xVygADjNX5wNuWJSJsstBeacqYlnK
	 6gqHEeeDy0U8U2dxyIXiV6CcZT3wu1BFm6DWRv7QuzwPvdpF5d3IW+aHrFRCLbvcJO9Q0
	 7GWKA72O0MuCbkPNbUnqjyjiZl28RAkRRpyeIyQ3IF1iAfhnFU0NZYz0h/G7XJ2HR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
	b=aWhXVmNsifze5QPuIHdzCtsqP1u6hQOEmQqSRaWRP74yUJHN7MjxMuv2rUNg9xHsxiI2
	 WtK399SJasX8lJMidpskikWKL4VKYvIw+VP6tHmDZSf/AAhcudhwnFwKf+GpKKpqQ/UAo
	 T6aab5t2vaNQrqIKuYPJEgrKb2Ov6FdXXralZOSSr0jT/xBqNs77iDU9Rovh95BNNMAz/
	 aW3K5XkOdm5gI/yxwYTYn8vqZbHVV+YypybF4xIa7BHbUzAB7xEv0W26PqDngJe3J9Grj
	 nodbKvghzFXbPPG6VPJP5c8fOs/IzyDjuBtwETXQ4576O0m94Jpa4dEa8ezOm+UwJ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="plbaW41/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65895606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65895606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plbaW41/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNkp2030884
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=; b=plbaW41/x3UO6KUL
	yrtzWP8TYBNXWhLXhtBy3to7wZDnfwwFKMiDFgVK0S7zOulXwyQUpIJC427jWLC+
	pylL6qZYnNBk0jzF4bxlDr8WbeOwa440vb0XV975CtWyC4UcP6hDhLcgutPMUeK7
	SSc9KR4QVkfTyiROcJmaw0sZ9SEc4SwFSxyLP+Q5zM/tRwNDS1lCGqiVaWwtS4+I
	SQSM1h8ierVxDkO0jIwcIhYt8U3YOZOn1NBlRZLeYNfE2sp5d2a3s2jrBRaBLc4t
	bGHqNmfaddsy1rdabHONYzRjQyaknfCfHUdmxdYAW/RJkiuKX002wRRpr0HaF58X
	tZURKA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjequ-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1770648a91.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423985; x=1798028785; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=BcpwJPFNNkx9iDIp9X5G9AKiBR42bW6w8g3ET/QYmPVcfMDWshFUE0KoQaTDqpT+fj
         0WYIwm65L5150bRWqREELX0STgVxFNhevc/hU2N7wd18zPwEmDw/HgMzMswv1lPAquKB
         fLZsjXTzGQj2wL/1OjNZkUQgCc3nYO03cUjk/MqBFx8XVmEbB1duXQvo8drIWKXJk0yV
         oFziWWoE+7D4Dwoq0F5SxMs48r4DLF3of3sx2WsU2XZRMbwTDmJy2dwTFr5ZOlqd+EtN
         kCEIApkvCX0BJZAlumUCMofWil2rzLpSqHl/C7cWm0iMQoKOc7FySH40kG2dcyq9n3d5
         afJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423985; x=1798028785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=rVDp4y8ZHJzhpTH4se4DPTkQzmGGg+WbPAHDMMhCJ7N64//YFva4z0Rvp6ushn7DUo
         zukt7694OZ6q5b4PdI6uG+a1dSSQCAV+Zr4oPV2JXzOGlo4DKJZV2U6L4Wtl3kreBjV7
         JqTUIjTGt7CH8/PCyOAsIGzb6WEIqlsMuSk9mmW5YpIiFRYqPKpAdi8yNfWUE4g9dP2x
         kZeBnGMLE3Jjb0T3Tfpq7pmTMX2F/FOG1K9RjuqOsRcLMlvbRGXUIQdMUI8rT5iJ4zvo
         nIDDEjXerWnpAT24fTdizZIBLVG1ODeKwSgYxn8T9Exo3T4ivc80I0NetQxj2iawzNQl
         tLzw==
X-Forwarded-Encrypted: i=1; AL+hErECnahId8eWSiTgN4FGvL1QdD9ytXovl67GlgXWKeaH7mBAItat4sQfsW9Mnxgo3tUv+noe6hSCvn0Z@vger.kernel.org
X-Gm-Message-State: AB4q+uHTYFUz+QGUHPdrKIPfqprfGGLsMswpEY+CWmYsibY/kZ4v/VGt
	L6OLFFRbQBzAiYtaC9eoapFKKJuZqdG2UbDpJM+KtzhcLRLVA3QyOpfjFtS2MerFQ8PB/5XOMpz
	9xOMeGCCpJIjNv/oD0RDAZaDb43moVh4mtyzhJ7ikVWyF3ubplyPzitCqsC3mTWpm
X-Gm-Gg: AZFdTZe81Weymr2l+9rSuCR1d4y3WVj0rh5N3eCK9krMY0NQ9sa4RZhGps0JhG2SwL7
	SA4k1DZowFeNUbmO0uOzu/3bWC/A37lWzHS7jF78WaWNqUQ3gIOZjKdtxKSfvyFkI5PtfmL6LEv
	g2RNZgph1gTs35Srl0dCeU+fq/lKPUYpNt854tB8H5TramUMjWavuCWh8CHjv7twjOz2iFS5YNQ
	U4l4BYNSWuNjntEan/oANbiYlWOlCgmm4qES5ef301/maoZuIVjKYTusnSCKJtiiCXWTLxtU8qm
	ZLB1soR4W3hmHEdvMld83IMwodeu8IXLP+rO0Ix47ROYWpJ8Sg/+TDiirqtwqplvtxH1dVMY3ND
	vx6o7+fkNRccWp6HM1ZbRMy91hm5rrztHn+u8LFWxfmQXBHGFcI5d8KYREXAtmxADyRiGeX+x+3
	VirWFTdx99bO2Y1hw=
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239872a91.56.1797423984949;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239841a91.56.1797423984420;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:41 +0530
Subject: [PATCH v3 06/10] arm64: dts: qcom: lemans: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-6-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: PruM0Qd1llMABWhuCbuUYHq5py4TVzYt
X-Proofpoint-ORIG-GUID: PruM0Qd1llMABWhuCbuUYHq5py4TVzYt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX+SuANKV+JnaG
 zL8gQpMpoD8QxEFJay0BGVltrAetaJCRYY1dqtaeArK8gDdRcePPch2m2B2sQyXHBJFO8LuzzMG
 aF/pEAyx7c2K7Rl6PJTSbE8JzO+AyvQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX80KnWH50GAki
 KEj99eoXrh6SiU3u7P8f4gYL2V+Qbk/rYi+trRryVxhcr2rSsqny3HfB0rdq4ySxFjYnuIkh8ri
 gBEh+OZAxms/0hvt18i1XESTB8V3cf2YimET+EVpJuZnDYY2FKqrZR2bELZHr0oRKmGNo/+rnIN
 BngGfGVAfm/FBpQvg0zEYIVbQ8VHXARQqOHDRYAZ5cTzDQLEZR3VlWh4SuzteQzjepGhnM794LO
 p/5ZndLzvzjQ5JVT/UQ7I7MGkSEeYCqSfP1AKtmSuXaUDS9IaH3wPdyEwhYrSktA+dQjKl/Ae/S
 D1HSsZHFczuBoL4FiQv+17njh3Oopuox5UslV7r61aZ6zFtI9QPaQN+p9sbGOD5Bey8SdYhJqOL
 KESYW8ohSuDYhBcutJ4+SiR3bpSa5DOGTBiCiG3s7yaYGXOqXSpYnvlCvZbLIchH3dOfqNUafJu
 L84HnJJ1H5A/Ip6EuUA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b228371 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=cV2z5tzyjUHL2YBgtoMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Lemans
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 9 +++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..073b755e9f3e 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -3310,6 +3310,15 @@ data-pins {
 	};
 };
 
+&tscss {
+	clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+		 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+		 <&gcc GCC_TSCSS_ETU_CLK>;
+	clock-names = "ahb", "cntr", "etu";
+	assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+	assigned-clock-rates = <15625000>;
+};
+
 &uart0 {
 	clocks = <&gcc GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..25a2098919b1 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1732,6 +1732,15 @@ pcie1_ep: pcie-ep@1c10000 {
 			status = "disabled";
 		};
 
+		tscss: ptp@1c80000 {
+			compatible = "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			status = "disabled";
+		};
+
 		ufs_mem_hc: ufshc@1d84000 {
 			compatible = "qcom,sa8775p-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

