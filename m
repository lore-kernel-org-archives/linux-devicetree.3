Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106680;
	b=beh76RZdr7C/+57GWvx0fgcDP1A6AvHdpgTE+apZRqQhnjmV7EUWu7mZm25/AbT/UODR
	 /fU6KdLJ6mh8WfvS2b6KTM/z71xeTZp7kvOjwuRmQIWOpQ4pDNVnCTh53vrlx7SPOQPDY
	 wRSrsfHWV3Iz1yaogiMVv5jEcwyq+RF71eQsf/u61zxQkdciwY5PQvecfxQhZ9kz4pEdq
	 cMzptZgF7vHlxK7pdRasCvLyybxNRKnMQwbPLrbAVXe0JFkuenjBqrNxYZQv3YFCwdftZ
	 S9aL2irOkqqokiQYSKcH1F9XIN+apC3XKn9gUTCj/RWAq+Gei4QBmwY5FZqMzw6/PQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
	b=v6GilbX09/zFai5odp+I9jOVL7XJFrXjv9nt67/9rMLTfwOz1bzgdVQMsfnK8JlNklZT
	 ySYYFF2RNQZ9MtKl4z+82PItbRozrFuvPT42J3S97ip8A9gRRtmI1ylk7zbtQHk69JOk/
	 ARvISiz//W5R5XhaRiy3qG8HKIQm/14+MnbKm1UMygFcGNPWgRoQSXbgtEZ01oo5Depkc
	 oI5O8kc2zs4o/Wcie63vPqsmn8iu24rNcC3ENNZmacA+zu+NIbn9+NvCx+SPcJhCDblJh
	 oIk65JuIu+/41oEl6ht1sgDUWOMZK0LmHD6CmVxoj8K7OVm7iZxBq2ddG/JTgQHUZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbXUaGq3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWze0aVp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D591606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D591606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbXUaGq3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWze0aVp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LHQt1240001
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:31:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FvZAQnzICsyobSIsR9hGeh
	B4EGrZ5pvc0bN+bBhtYWY=; b=KbXUaGq3ltdp+oSZXQ3gkzmmY5VcDy1SCSPrYP
	vnBWG9Vq5xn0RIoMgy8aNo1bJj2C20Z3iatyG/vV0BOZambhFTHd4Z7LPLXLtBPc
	a1EEWlwaFCSeFuDK/cm9opGrEtdNA8vyb+wRhLnutxEn1e0IZEiDnMFDYrfpFzG+
	Ey7VxxO77iWbzII3kqqmKwOli/wd9p5A7ZDcyA885aIyMeROon1uXB1bcZ3VgO+b
	kiZe1Uq7yPYgndM5DUS6MCudNHNGwIAD4BpsZ/1dagwCMNm4XgSE7Eun7PvQkJeG
	SxqDh5DFsNChQzLUU40ZlYvM7JMZMo0Zkr3NsH3XB/2EZECA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60sxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:31:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so3845538a91.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796106678; x=1796711478; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
        b=aWze0aVpb+5ieHDpV142CW7Bm1gVosSVBL/ZTZROdSRzgG1PESs5nkl9ZOUwt4s4ez
         yNryANSGLyxAtuVkXrZ88WpvvAK/yQGmVIeaucOk89rY8ba8VWW/H5mFRTSJyXnLgd+e
         rHTuxZ0jpS8DIih7bOZ0tr2ByK9MXd5uf3dDKvpIhwowVriWCeD+zxAoFJIixvlNS6wW
         +C/8JjzO2Zz8RIKH9HCxe80aHSKM0G84fE+o0VDQ3s0yoamH5bvRfUu1x8yfgot7K1LZ
         q4tWuhlYs65Ia1NOILvBBPLLk8KwaRPJL88BhqWuYxzukNkGvkyKZaU86VFPg0VZo3Ie
         wWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106678; x=1796711478;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
        b=IujvTEg3PZOGskPl1RuJw103I5dFVRh5Lywgj3jP2V5vKxVVBwWjHBTGyAl0884r8R
         /LDCPSkSsrMfgWRaJYHjzRI/rC6LPdM7SlMb494e0zo1btdFQEDr7bx10UgHGEZgkkHy
         aHbL1LqPesI/FjSTCVhV5GwU++B2C2Fac9Ztwwov5U/l1J4qpuXOvaCHDpEcqkEJ1wCq
         Nje6qKxIF/fx1qnjR16YfbIMydiphJHuaJ6YC9fXozWYevkXSkrmC0Otatxk/aN68Z1N
         lghiw76m7qLwGUhtC2/Y3hAtssUBK8DMfYyQdt6/A3Gv+LsLR4VBxgapQEmbD5SdEjDm
         V7Fg==
X-Forwarded-Encrypted: i=1; AL+hErFISi71S3uZj7CF8p3kylrkmHuTOaSgmRRKm5f3g2WtXqrKVPluM9aqfWEDBi0AyAxTXrSwr9Evbawi@vger.kernel.org
X-Gm-Message-State: APuU4Z88T/72wDxyFNh+FtIVioNyodFFttkooYHSb1Nm1bnvZFKy4Pl/
	5wh8pezzw91nn2vVIC2CSx2xwnfrlFjwkQn+hT2atkRXcqS/B5Vz/Z2uB5S3xsalgQKmloba58k
	Q04pw+XzGpnr1AiMCF7RklPiI/HfQBl/LzuqMAHhBtPpk9q3vEBE7Rlge29LGPeOZ
X-Gm-Gg: AZFdTZeBGSXGfDDBUTNoqEqKPNhWF1VW7uhFatzbvFLmrk62Kfjq78OvBJ92IiY6qJg
	w6gb/IgaReVBmsOqzFstm+5iFZwvPdbKyxcnmCTmRrZ4F36I8AzMfSGZM++NzquIL5UarQoDBH/
	sHvVHU+JrwQkWCUH46YsD4ev+66zVAm2cxLHItU2kG1o4Usd7lVlmTYP6YlJLtRrNSs07RIs/7q
	Alpmyt7U0VA8Z1Mdx168CygI/PI7gsD4zG2Bk6jAH+UESN9Hd6wy0uQlryPAD62g5b/Kk6Yv7Wu
	z4A/lzbUA+KSOOa4CuZpa8bf+l5eaOPNyQljmYlguJoSUzCU1AnvvZPXlV/RNEWusIYI5RHKqnH
	tLi2Jtr4SKNdY4DSmV0EdIslEjh3HR7Z1rurVfSo92m3hRtSAoI7MyvyoycXXPeoL7tQWSewqbB
	Vjyk35wNhZh8yFocnBxWrlN5o4UO/6Hpb5nio=
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr39429858a91.47.1796106677696;
        Mon, 30 Nov 2026 22:31:17 -0800 (PST)
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr39429832a91.47.1796106677166;
        Mon, 30 Nov 2026 22:31:17 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm60215719a91.5.2026.11.30.22.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:31:16 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:30:57 +0800
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: enable ETR and CTCU
 devices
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
Message-Id: <20261201-add-etr-ctcu-for-kaanapali-v2-1-91f1d133f7c5@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKFpDmsC/42NQQ6CMBBFr0K6dgit0qor72FYDO0gE4FiC0RDu
 LuVE7j5yfuL91YRKTBFcc1WEWjhyH5IoA6ZsC0ODwJ2iYUqlC6MPAE6BzQFsJOdofEBnogDjtg
 xXBB1rS7GmLMVSTAGavi9y+9V4pbj5MNnby3y9/6lXSRIqKm0zuDR6lLffIz5a8bO+r7P04hq2
 7Yv74YB2csAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796106673; l=4969;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=y0A0DgnHN7iLI/ak8V8qrAu1y7vQTCPPRqGz330vpZM=;
 b=b7FU0nfuPSgzVsVZg6HjRrqBLoD8XzHiU9dBYG0h1lGxsPdy6eBA1Hf6XQrOTZJTUea8VfgL2
 YIbkke8981BA4EGlaunX8u0WFa9A55IrRHqQPd2nQqlknocSOwXKIwI
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfX5J7SuUHCbwlq
 /fPrE2pj1TjwhNH4P5hFaTzhQnJKE54zKCs2nS5zR/IDu1zZjV+fQiMTwmV1JsJHNioe6uHm9q1
 /+3fw49hu+/bI2aRDdM6XPSuwNHWNKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfXzB1200f6uCAy
 xWUOfsoywyEsU8LAG4TMC1veVnF1EhgybZT+vV62mVvh5UXExEBZhlzvWWGNZRrQ/TIuQGV5e28
 q+iBeC8FD6e7obfjBuLFuaVd/v8hU+JTlUVU/mrlR/P2SRHDrOcd1qPK/maCirZ+aJ1dorfMThj
 PgjxH/wYgff1ogsbT1jgLhSThHXjyxr74kINtnjJ0J+iHjQ9pxZrxCCCgp4P9/UUUFZ2nSM93wk
 lvmlK0QbDS0iKUfqA0ro7P2inspY0P4NgbrH41QhA+6Ap/qM4UatpNx4LTkL08ZaMklRDB6O5j5
 OOAaHsdImrXEmg/tsZ9/Vnue3WzkN6DbzBYb8kWQhcAIAYz+dJo0FNXCVZacSws0ismpmsdRF7X
 9rioxzmMixL5SqauI2LxDS+2rw3uQ32Fsam0b6TWBkdZamPedXdtsSPXZh3qDqbPYpJofzY1do+
 S9AwqCM4xjsERKIxulQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e69b6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kFQAvpsttJVeTngcj60A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: xyVnOMS_C4J97CTA5xknf9vrj-QX0sRC
X-Proofpoint-GUID: xyVnOMS_C4J97CTA5xknf9vrj-QX0sRC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010025

Embedded Trace Router(ETR) is working as a DDR memory sink to collect
tracing data from source device and the CTCU device serves as the
control unit for the ETR device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v2:
- Collect tags from Konrad and Abel.
- rebased on tag next-20261130.
- Link to v1: https://lore.kernel.org/r/20260714-add-etr-ctcu-for-kaanapali-v1-1-be5cd7a3c656@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 176 ++++++++++++++++++++++++++++++++
 1 file changed, 176 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..6bd5f93123ef 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4739,6 +4739,35 @@ card-detect-pins {
 			};
 		};
 
+		ctcu@10001000 {
+			compatible = "qcom,kaanapali-ctcu", "qcom,sa8775p-ctcu";
+			reg = <0x0 0x10001000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb";
+
+			in-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					ctcu_in0: endpoint {
+						remote-endpoint = <&tmc_etr_out>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					ctcu_in1: endpoint {
+						remote-endpoint = <&tmc_etr1_out>;
+					};
+				};
+			};
+		};
+
 		stm@10002000 {
 			compatible = "arm,coresight-stm", "arm,primecell";
 			reg = <0x0 0x10002000 0x0 0x1000>,
@@ -4878,6 +4907,121 @@ funnel_in0_out: endpoint {
 			};
 		};
 
+		replicator@10046000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x10046000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_qdss_in: endpoint {
+						remote-endpoint = <&replicator_swao_out0>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					replicator_qdss_out: endpoint {
+						remote-endpoint = <&replicator_etr_in>;
+					};
+				};
+			};
+		};
+
+		tmc@10048000 {
+			compatible = "arm,coresight-tmc", "arm,primecell";
+			reg = <0x0 0x10048000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			iommus = <&apps_smmu 0x04e0 0x0>;
+			arm,scatter-gather;
+
+			in-ports {
+				port {
+					tmc_etr_in: endpoint {
+						remote-endpoint = <&replicator_etr_out0>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					tmc_etr_out: endpoint {
+						remote-endpoint = <&ctcu_in0>;
+					};
+				};
+			};
+		};
+
+		replicator@1004e000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x1004e000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_etr_in: endpoint {
+						remote-endpoint = <&replicator_qdss_out>;
+					};
+				};
+			};
+
+			out-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					replicator_etr_out0: endpoint {
+						remote-endpoint = <&tmc_etr_in>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					replicator_etr_out1: endpoint {
+						remote-endpoint = <&tmc_etr1_in>;
+					};
+				};
+			};
+		};
+
+		tmc@1004f000 {
+			compatible = "arm,coresight-tmc", "arm,primecell";
+			reg = <0x0 0x1004f000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			iommus = <&apps_smmu 0x0500 0x0>;
+			arm,scatter-gather;
+
+			in-ports {
+				port {
+					tmc_etr1_in: endpoint {
+						remote-endpoint = <&replicator_etr_out1>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					tmc_etr1_out: endpoint {
+						remote-endpoint = <&ctcu_in1>;
+					};
+				};
+			};
+		};
+
 		tpdm@11000000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x11000000 0x0 0x1000>;
@@ -5692,6 +5836,38 @@ tmc_etf_in: endpoint {
 					};
 				};
 			};
+
+			out-ports {
+				port {
+					tmc_etf_out: endpoint {
+						remote-endpoint = <&replicator_swao_in>;
+					};
+				};
+			};
+		};
+
+		replicator@11306000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x11306000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_swao_in: endpoint {
+						remote-endpoint = <&tmc_etf_out>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					replicator_swao_out0: endpoint {
+						remote-endpoint = <&replicator_qdss_in>;
+					};
+				};
+			};
 		};
 
 		tpda@11308000 {

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260714-add-etr-ctcu-for-kaanapali-9aa6b297778c

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

