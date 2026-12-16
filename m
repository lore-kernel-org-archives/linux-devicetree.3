Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427878;
	b=ab//tCMIEKDUIZyxUBe6BjB/rRMHwpqtyL4S7n6gjFZvG5FB8C/P9GHPeTW1LiKou2tV
	 4nDwWcyLULEbQDyTfHFpi7q5nHuURfGC/IMoUq1BRhzIKBckX1cbiJLlBW01qWMrVn+io
	 +YTdyKS6poPIrogdQoXJMrzxknvV9DFK98r9wlwiD6W1JpDYKPYeEt4wHXHxdRi1ppY66
	 e34ybGfDYDVl6FCjei+TtNF6Bf23YSrodDW3FXT4LTg5w4Ad9cFkts80e8XhENPLGWAHu
	 xhikm6BqccqPeutkXsEddDgChnybZRDxOZQjdZvCAzdRT+sFBxRxfM+IeOBfJloRoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=0zGRjOnO1SWvomHMxssmgiH30wHnUuN2yaXsCecZ3ux1Gv6WhVeb9KuThY9HfCAE++20
	 cfa4WGykX9DKBtdMz8ihgCX4bmqIdoq7KsQyGkSrnFffXgFxfs0m4phMde2Nj30WF10S/
	 MMit0Fh6UkzxtJjZmFLjlNLGKxKoWBROVdjPGv9uiNPOll+3k+JUIaRh6KlHg/JYhm4z+
	 M88dJqiUN/14QnUwx/5IUfF/RORZJK5r5eDsRBHGm8CBtcwoy9LHtr89aUbq7Csgng/b7
	 +OWQiionB5sCQWE6pNuJGBSSAQGj3cdUKWKZcGt02M1SaLw7Y+yTjEQYifFvOiRoc4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ak+OSynf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPAtybdU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3059A60A2602
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3059A60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ak+OSynf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPAtybdU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKv71405496
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=ak+OSynfsgr4UQCb
	+u7wdkadriXQQGHR7hT+fn3AKUZkr+05QdAKu93kOEPadDKKGPCAi/yXn8NLBo/k
	cH7VaL/KnC57dyjG1M8O3l/sx04kYoMs/W1rPxGy5Hef4F9s9RCXqQ+P4dV+PUVk
	Rz6Cq+vTAImevlr/ehEgOyQi79ICIL3D4nmCeRbVfibB379iPiFpgSPBqT2Bn9DN
	bVv37T+gwSwFgC2M6blklFAOorMEgy+GTYhqXxOxOZL8d7tJVNOvm71eaknnDPx1
	r52UZYw/xS2huZ1oIhy2pypNKAnPnRrSeiqPil14CJmMflCho/TR8WaZqAZu062Y
	8SkEOA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bx7s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1948300a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427875; x=1798032675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=QPAtybdUU2gPJvwFhC4X5gA7z9xT9/owoiEBZ9vyMk5zZwdymUS2pCjtEuAdaJEUbu
         hhNUJA3P9LN0Wvb+MLDwn/8hFMGRupTkCgLrP1Tm/Z0ccQ4YZc/kETrcQeVlllBkxFZO
         PjBI9hqYKlpkCHacB63EEhIJqqcLqOnEmS3juZ322RMsKwvjtdnOOQj2YGUeCI1JHZck
         nSE5G+6y9A2n/DbP9LZp66wpvlqgMpJ9PGOBNHaxgJS+8R8MAcvOEAjKeJQvy2eEOOb4
         Tqa9o2yXwdRIxJ8IlMSvZVVTINtQRGF6cY58TIP+qD9Yli5Ntx0ySCNBvcHJDNebR2D/
         glYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427875; x=1798032675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=WM+WbsG8bD8kh0M2ZMpmJyjmDt5nabV+veItnUAQ5KU/0YyOOoBmU5cM0f1ex7qFhi
         gRyP5kHnwaS068tCckNrKYaU9fpvHbDLpKIXdB/M/ribPqRx4NmVtCjPPZXsMMzVPUEw
         QlGE+iB5chtvfTBGI7uJRiefLEraV6we3he2Lnsg9zFIKbhGzZ88wbXFOHen3oqD/HQ+
         GePtkklLL7LFxdFwfRvp43Vn/iprlA8fqc05JdEpL1tcvzkKUEzWbclpZzQTmOFuK+SU
         aV+HUWm5/ZpG9eNFaGn4Jer2joCPRADzed85AgjxarDyIaf+4nMhtbiuxNe+UMXsSIEZ
         YgaA==
X-Forwarded-Encrypted: i=1; AL+hErFEVsPDU408Ia+DR82L+8tqIBODTBydhfYa0l78WD55aU2AciZDy1D+Zk55izvySkXlPIU+1aZBhmCX@vger.kernel.org
X-Gm-Message-State: AB4q+uGCGf5xlcek5CbGBj4vBVB6OqEpe6kn95znikANPz8SFjUTHVoy
	gOljZcd62g9QM08hr+Ovpl8osxA5k6IenMfVvIHP+E+wr/K9ireDEP87XUp0XffF+CosD1DD0hT
	6uMnukcQMTbKUbz89OfhCllEaokapmvO2yGHSjCCeA8uZp6u3kwvlLaodGJnBPJGA
X-Gm-Gg: AZFdTZcsxAn9PiAlqgijCTYPJZPR0YtLdX5tB8xN6kYCYG2RNchE5j2a5Xp1XfJb5tS
	UpIND5N0AYv9xM7FHzOAxmGQvlMWYBQ9K2QaH9y+4PfwjB7tbJBnqOVTcRM8X9Xv327+bDVE51u
	23cS2K7ckh2qo/1dHjPhodwdY7eO+A+luZJ8dEz04SHgBor6uQS/HfnDY6ymz6u1PU16I3T6qRw
	IRhrVRx6nyQlbB3+ke9w45xtXhGaeIJKENsjiwvPJUPbYCdx9hPYHCow0ILYeRl0jzUf6tOYkRL
	8a2R18onGo8BdR03GLpCoj8X8MTvl66VFC/z8sRYJMyPOwIEyMMk9nUwhk5qw1HIvz0vP3oxdNU
	RlI5w768QkQLgh3S/lg1vfigpHfOj5RxTVIjaE1SdOCUpAyOu9M/yCqF7iCUF6RHPm7x7BxzQ1Z
	AG2yUB0fSTOJXchYJ/xyw=
X-Received: by 2002:a17:90a:bc84:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b94ca46540mr1338513a91.59.1797427874257;
        Wed, 16 Dec 2026 05:31:14 -0800 (PST)
X-Received: by 2002:a17:90a:bc84:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b94ca46540mr1338477a91.59.1797427873486;
        Wed, 16 Dec 2026 05:31:13 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:31:13 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:00:46 +0530
Subject: [PATCH v7 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=DSmW6xJfAZ9/iAIpQXwGkZgAXShK8vgN1d3Gdn2zFZvROxcuWmDmSlhJN+JS/IKpfwkvPysfJ
 jYk5vBRZJbuAuKv/bZNZ9bLHnAhitncfwWAggH9+lexvY4ii/GNu6dS
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXx2qFwFB5OmpT
 SRmU9BCZ3g6J7KnJtVef28YAWHsJ0r7qMi2W5uHfrUXDOWJHdE79mwrwJfwiOV5GhpKp2+UCFAa
 fVH6SO7iaesTp60/L+B1JXQDN8nK8/o=
X-Proofpoint-GUID: EPwFTpN0K5dbQZe9AYOUA6IkEHk3it5U
X-Proofpoint-ORIG-GUID: EPwFTpN0K5dbQZe9AYOUA6IkEHk3it5U
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2292a3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXwXrE5ey1Ox0C
 Vb2D/926MBEknQwhw8U9QFQSL0JnpzgsMxbjQ9Bpqv2rwxJVLh3J8b7MMcEDbu37uZ489nv3/4h
 BGcM1IlpTl1TKBZRD/gn+8BmxwTujh21rYMNWk+EHYWHwBXPYAs00EnrKMK84EuqRk41TGWKXwZ
 xbdW5Meb325XX+XWSzLjsf6FoIDk1hdySLx8EdbpWxt6DOS9NYdeKAXR5fUKhqUf9swHsicENDq
 nGhr+qGcpghxmjRwcVnaNiclQI7jjRa/2dWBHio0ehgrI8NIu7SfMmxJ3AgeCpd9T3rPS51ASnZ
 4NAvcj4Z48iVbYXosuV6FdlIJSWj4fmv6C/bxmdsxC20Dm+eoHzkB13nsC93ajwUrBkKJTjCY1E
 2eU3Ux8+D8PKgmo1RpZ9t7KZGkKaQqb1P24gv628GIWbchx0FQvXMyLN+vUQsSqfLfHL4RTMIYZ
 A4oyJdztAWQ1pFG/5/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

