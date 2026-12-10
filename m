Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908928;
	b=OEcokD7L3xNH/iRgsCPt4AgPOmXL6JYT3+cJDw3r0DQbnEM/DyN5ST3lYWpI1+IEY+8T
	 7s/tkAK6DtwZ1Av9v5kPzs1E1MReVDeodTSXtt+2L1wbYZUvgDchJGRc5FKuvkLjnCpWa
	 5MiD2E1i13lEZjJDNLCXnkHpMQqCwYpF2qFZcOiu8FU54Nl41tSbE1yGYJNj08bC3Y/hR
	 iey5TFEwgK4l54zpQU89n8tVPoybDCG8Da7PZAQNyMkyez38OgDxeXDl+0/v4hzXJ2M/U
	 Q++ZGBJ/LT/pp65FoujWFi2f5CdBugJbaObkqC/cwAnRKWMqBlioyJBRCSHr9YmEkyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
	b=NV4thFKjDQHb85no147499gswZSxRfAAFnQ//iUbvQZk5ueajsAm20PD5ccNtPq6J7FM
	 0rbj98eK+12CXZlDPw73R+pVuVLJxT79dgRQW1FSPNSAwLOgBWtj9eVKL/r6vq7GWAQ1s
	 9anrlABo4uR+hJfpD/GKLqI+4ilxTTjqlP3y4ZO/F75M5MSVEI2AvJ1CebtAby5fRS1xz
	 TekdAC482r2hH1dsH+S0Z0gQk7CimEmOLV9uiggXVLJLWmW+oO04f658unHSvset+j2uA
	 B5SZC6KvGaZNmSbuB3uxGghISE+3sQD4CE1v6PJy5E1XkhuFCgaGStISz+KCPT3ggGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TXj/gejB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MMnfK/ak";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C77606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXj/gejB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMnfK/ak
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACCNQF3135482
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=; b=TXj/gejBxfcvmH3q
	hHSSAF7mVDH6cPChD1BwmkP6fl//B9NjOCgY7Lt1bnZ/UH6flaNeZnxGv7njt/V+
	BU7Xniw6PUwZaSuYXvZRnXlYKtdwK2geqJlj871CpiU1jbozfQx616hCoZrX2Arz
	5vDFvfkFt1qKGWl0g0aHbCBqagpHq529YoSgFLa3tC8FUNJxUDUW7HW6pqZrZLT6
	ayJhX4jiAhB9DCOJE5SgzMRI5EGfGX3rZNbjFwlm0RE36F5ij+g5YpGlPeFxA4vA
	xnzG2DBp6PRLG76j81na3jztI9VVt9qln+6DWqkRVKD2knmTGDbLXeX5yTfp3Yg3
	41W68g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb524ahm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ba5fccc4aso44907041cf.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908926; x=1797513726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
        b=MMnfK/aky1cK/yJ48/KXXrJG0BQkJ9XhLI6DPqGq6Uufo8deaXZIgESOvurbaNLzPz
         i7pI/XwmPdTvxhJwxeMqO4f0s6Mybe9RjdXMSTr5IS5pbvwCXEh2O6d8CbRVAdKo8w/b
         k+G2krbsfl7x7Oiq5Kel8SpI4r6GpBMF1jZUkjYLQ3O1i6fpOCLRWIsQacNEdIOw9gub
         0qrKseIIBMAcZWNbeEMRVEw3BXN/pLUlxxx2mz4SgM8QlFoMPWKGKGb3eVNjUTIrr1CL
         982ZUcJJO659VkSgRpvtDPHgWZ/+9WdhK+xyuH2b6lGTX5ly02xIbPygy6ZVrYkirXG/
         FBOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908926; x=1797513726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
        b=gRyPDCXnCVvw8ft4/YYi+9u60PmvvXM7g1cbTrgwXebCwT9UC/wmI25IZciyC8HeWJ
         5dmi9qrhnhi8N5Do8iX4mxs3CR/L0a/xK7EsfIsLdyJpi1q/CTpgdjZLaFhWjOUs6xGI
         Za6ZueawHNdw6BX3STB22ua71s/OSz5oSqOFlGVHHw9qv7a7MddW4uic/ZY38J9AXbep
         CQoJPb9b5HqzQoGMT8DJdJkVCzbgPYyduVj84FV2Ek/7bQinIPdOhucN0JUGBCtMr4eD
         dSZg+lTMAGST9UU92q6yGfAEhS12QpxmWBb1OpFrwvM7my22Oi9Vfmix3bxr6NxFK9iV
         +yeA==
X-Forwarded-Encrypted: i=1; AL+hErHKzGVYKqE1N5PjQzEaCLb8mrU1x/RzQRB1IU3J59QKoHlVj6bEksoc7jvgou2c/07SMqSo4IllgAx0@vger.kernel.org
X-Gm-Message-State: APuU4Z8RYF661aNJZAf5hs1gYm7EnvAvu7swnD+SRzj5IN3JNlSbDPgM
	6ww6o8GR8Z56BwHd8MeVYgrr5WBaS3ShkOvvHkWwxtxGhWFpeJeOr18k8C68cXtCJrwPvWtF21e
	8Z5jySs7n7DbpPlVqnPvrWBkS4MnTHFaew3P5jXANwDO85tzdI+3/F5FpX8Uv6T5FNdViAG6O
X-Gm-Gg: AZFdTZfelOzumQdIZV+t+k2aQDdCFxZRVZmfdin2szYILPqPMXOhCX6I1BPfkcjalOH
	8E/Iujz68CfvBp0xbErS+YYQ5TPPRKwCtdFOlNiJYLkq+kL8bz11/sGTK+rTdlkWHHyPXRaU+8N
	NYPk80BqESPEYq16E7Lmx74GhfM6OV2hfgjdsdFWql6whwSP+kOWQjsk4CGAU/2e/K/+uv99R3g
	KZeM92tmc0bbsJsEzO/qDDmQgJEcJ/FBva6uGo2SV3WDD+B3fdjHrR+NCdHWRBdq72Je5+YtPLJ
	WFnGVEfJ1pnyHMg2hMhoWiSbI99PsTMlg9fTaGE2AUShbiCI/63XhHEOYkGBT7SwR0Gsnb5lr0u
	bRk3MgeqSp5bGF+5Hlk5piI63Cu0ijZe6sZiZt6sTArA8L+1FsGQ9RfzVpvhBhYXWq3Bu9davAG
	dDSPVGVPecQCmXo68wyZOSAWWHmBc/e/3st2U3nE968hT1RbJnB1E+FLYMUsjcaQ==
X-Received: by 2002:a05:622a:1794:b0:533:340e:7483 with SMTP id d75a77b69052e-55e7d8fccdemr93022931cf.5.1796908926392;
        Thu, 10 Dec 2026 05:22:06 -0800 (PST)
X-Received: by 2002:a05:622a:1794:b0:533:340e:7483 with SMTP id d75a77b69052e-55e7d8fccdemr93022411cf.5.1796908925930;
        Thu, 10 Dec 2026 05:22:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:57 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1702;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=keZlkyyD+oUVmoeNXe+ZQxJHVwnpYkuVqcX4Va0Ct5o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd4l1y8m7lXeo0sznY2SXhEO4j+vFoH7cR8D
 IvXjNctypCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqneAAKCRCLPIo+Aiko
 1WzdB/4iJnIdGcU2DYqg/Z0asrJewQxC2YTgkh7Zg5qnhBw2UhSvGu8lYQUIj/cXewVble5Q7eD
 cZb/m5uUgr8XngIXI0jgHUAAu+GLyTzS75L94hzqMtbtaKCAxY+fYl0B+/9h22TBZWsOyLvVehW
 aEkg7fJFM8TQp6miWajWQhzwfEoSgKxePcVbWvFUr0NcxHCyGQxJm9ky/Ehl9YOGV/Lsdq6CikT
 1UivSDyyFBr+5VsPwRl9FwVRsHZ/iFB2itYej4fZdjUdTPNMdLihKBBqDxN0clrrxnSLq2eevmD
 dulIlWXJmYo1G709RvWZ1gsIjre8//hFBMEI3h15AZKXgU24
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Cce_i_FBQQDu5UrGI8v6bhrM8cIDyQMl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX0OWQbWqsYki7
 GsKxBWIYUYZRWhzTV5gLG4NF0AV95eq6K9vxa35uy9GGSmh0YjSol6MJq01YguhGoKVrFDAsgLV
 0jGul5svzifjVyM9h8dnogvPuz9sVNsfQdgntF/ZiFURFpuBGrDZrbNrUE9BcmQ2COYjKhP5nb5
 NMAyWrfcMBr2sDKB9rv+YDjUEAaPqV7GBGpPMV9dIWMtbAfQRvWaMN65fPiB0OY731FKeBmbVfr
 afER+/GbIhYnMBVMqPPhreq2oX8FMd4GPHg/xiGpghFHKg3Ik+dtOuk4VOdvPB8mYt9tOPBKFqK
 6CEn+wR2zuXMpPsFNUM4xzohOk5N/X5DSnteeHr5bfypszQmMo1AIrl2/D8LuGCgN+I24ayxnjA
 KQzQ4mrz6V4itA/XPpaUAagH2s48KL8IFBw1JVqQEmrMuVxcHLWC2P1oXjKsNr66y8A31bjp9jh
 9V9ImPw4mFane1TL79A==
X-Proofpoint-ORIG-GUID: Cce_i_FBQQDu5UrGI8v6bhrM8cIDyQMl
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1aa77f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=kCfvZJGldO2mi53t-5YA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXxt9guicPME0h
 4b7Xszv19DCVRmInb9GbgQS5Llqjj6K30enMMj7afXaL8krWsfg6Q/551GoAGTNp76/p2leMzjP
 oSJvHZiXX24p+bwzKrYHKdMJMItCLIo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100053

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

This depends on the fastrpc driver placing SDM845 SLPI session buffers
in their session ID window.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
their SID window"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index 97897dd1ecf8..f08ec998da3f 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -3525,9 +3525,22 @@ fastrpc {
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

