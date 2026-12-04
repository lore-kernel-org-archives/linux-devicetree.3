Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370847;
	b=MBDd3Jap6FaHJn+hOOVCVvmqied1rTLbJezJ9oo1tpHYkx/kBKEnzthTLANCXUNoGaMe
	 kkrhSJpZrtB4AzKpZBvE1krKJ3i1mPctmibi0fgLd+yxkZARYin9Ezj7PEXYYM4ndIagM
	 P29SEuazftI1dusAy46duZIo5X9tx7FE1olLrJN902Ig8wBXXf5YW5oTRMG5Snr2MFQLR
	 6nbSLlEXSuF3O7unsMxY50SZFaGuZdng+i08bw9WDbOj3iJGMJ5azyANpXKf+8Z6ZodMm
	 bw4iIMaJqT+DDCwgMimXnWOVBkGIWkUuoz8ISyQjTADD8xs7noXcjQyqJvt9fOX5BBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
	b=ZK309eSqEzNZfUGN7EOwbiYvQ54uOOBRofAWJTGFL/wL4iU7d+5nuBvUWA8qfc8GvFG9
	 mgZKHHrhpdTIM9NV0WJ0ei3qEbgw43tvGoo6wdbmHUt8Q+hr67LPKodgwk7Sf/JVdExWP
	 UCqNjcLGNtlqBCoulAXkSdicoVK4nmz89M8sNbb1P5pHjdBrfO2AFSm3k+nnX8Zwj3hVJ
	 zm0gP5yhPrUFX3tsdru8Zp8buv5arilXvV8KQ93/Zf4/4sMzjQo2xlONie215rqC7Xja+
	 NSBXLOfkzCHk9Bpquztfh+U8j1jMo1YhAb4nvxDwUxKp09T4NxBe4TcB4JFPhhvSrsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D52F606A6A6
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D52F606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GI4l2911628
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 07:54:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jvOmRzBc2E2
	DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=; b=Hemn1VuhGWT/CKjO2FbUHJxPSxn
	gLnSMKmwwfTf7H3IX7F25h8A7v8dyLQhMjqwg+u/bkp9xD6oCW2ObUVlwsglm8Rr
	KIvroy9PtHGKTJ08T8wyZTEANBuHVneMmb3Zg7Cptj5xaejI1CG7gRBl1Y4bbV7w
	xaIojRiMKoX5Q818WF/M4thSjD8940LHj+62PG8Bs+ty+aH9h5Zqm8l3MseJ0sEB
	mKUL/5D5ZtoX2tF9Pc8bjufJ/KvLmC2Ril9QaZu2HyvjE3Tv96ARtAEZ6HIHDeFw
	/5revHjrl17ByEDUMkFyUsMwXjT+Eyxfyic5k9Z9r6eDt0CSRkeCJwsTcgA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrer1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:54:06 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so503833241.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370846; x=1796975646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=KK38p8q1yQpK4nWDYTY4KjTST3CLM30Qrm8ZkmLH2CZFF4fye82yha1VnhVcXniHyN
         Xk1T7wFivaA2KqUxmSByLOo3Dfei5oBrffhVqY7NkOw7/N5KfLUh1tPo5aKV//gfXkMG
         IZ/pqOlaRxbjowy7UHg3o/8QuAhRFdv4YRlDJgpnkcTEUobiwGCKt5H5f45nDJZhB5q0
         qAesbAEM+89AmTdLl2YBSi/jXI2Npgxc8z2dHONekPUHdJnKB76fwWiLnQQf9at1Mtx/
         w+w9i9xT96/WYxhbnRZGbPCTWUYfewR6JEdWPHGwGy16BPIX9MF8Lq6A5Ri13rqRqiv7
         HtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370846; x=1796975646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=bnWCYMZxsq1gU9TeI2dnO2rjxA8GSvrsO6EhSWy7vXgO+5ylAzg6XA2YcS5f9ejZYi
         0nGzJFAMLThOvhn5Smc+DxIPqvgXEH3y61nw86RJX0XR2S6NpTJYcX3cFHlWLtBKKXG6
         dWaQUBjSPVQanxSaNqXB+FEmK4TS+Rti+zcXLeUJBCySneeOmtCZ4OGrHfZGl2L8ykdc
         k+RA6UFAF/C0ju65R5RIgquk+BxbMik2s6LJ5c63jVt4VNRRSkU7wQ1OXcqYOE/G2bW6
         fZI6dmrvKMQZzVqHuuHD3AYg77pqq279TbxO/AyJsp4cAKcrgX2lKPd8iEoh9SNn7qCc
         kuag==
X-Forwarded-Encrypted: i=1; AL+hErFI/xtPlZz4J7X1ihyMo7hYFP4u+71P65ZPkWX0QhzGIzlwyvhMHEkw/hy5tDXf00ASqugnamq+hLtw@vger.kernel.org
X-Gm-Message-State: APuU4Z848EY0uDt0EN3vTAl3VNynOfYRswU2WqGurTC97BYqJ5fsC9Wh
	ideZzru93U79hDl55PAWDy1DNhB2TjawpyXvT3Sac//LU2QtWVwCgeDsUZQlie4qZQrfhCQctAS
	Dn1y+HjxEZysCjsb9UNSZ8CKEye33zVgjVF1Xyqhs8fBCRRtUxuRTLE4YGj0eE4ma
X-Gm-Gg: AZFdTZd7CmoiTjfxntlqa8eRPU/70/GbQvdf/ZnGmY9axHszwF75JFzbcIYY/WLe9j2
	JztkTb6PgEgCws9cOuQ8f8hhwIlg6TiAF4qFnInvJnJzPRy1gNrRr7pHx8THtu6hGSDGP5fbTPU
	kEuqWRhVlRqdVWWvZjzdZUnC0Bb/UtcsMCpmQXxgyf7xY/JltBv+tjMNFlQOZd+iBDiMoCGPPlP
	YyH+yBWrlUUrOP0/4asLdJlIqjO3YV932ZoBe6Zw09TxYJ/y/uQgAVyYU1/wmZTX9CSt32qzw+q
	vwpi69awbaXLR+jZqBTBgLo6TV8wF11h1odJ9GcScJGNZEesJgZRNmqtZb+mmfMayk8JmBm7WVL
	Izz+U9FZS5f6kqbNZ7F00WhVgWUEg3SyHqcXw+OJFuXPPODx+U7LJ+X+CXKl1K9rGMt6d1H1I
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801251137.25.1796370845703;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801232137.25.1796370845236;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:04 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:39 +0200
Message-Id: <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12719e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=nNIQ5QJUbnKX6EULQ9oA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXypiIbVXBWzOM
 i0QpkmiRem7TbklzfWr5ea1Wfa0J8ydjzqebIXItH/roGeJEH1k0IqCwMS/Ss/SPrNKWgFLfD88
 lgsbovfVrO17KKqKzDXZn2l16/9h+PHhGCUtRd4H3kpzMOpCIyyRNdv7AxfUODfCJCbifQqjYsp
 L8CcazE6lCO41N7uZWi2MUstCM+TGEa+gnxkNm5hErdXlvEG1wxeX7JmDNjtmPtcFr1oIfAx9h8
 sKgtWhvfM6LDuttAPRBRukAycszB2nPNu3aUuJ5o+3OxVwo6jFP7hlUekLLWG5MXpx3Br9K3xHo
 6/P7JQ5N5yoHQSWcGmHiVSLOPxg76upptC7Fhai+NQKrWD25MmiJuw7+PbA02IUhaOxzA0e55sL
 m1qA7ppH7vWizO3khqNITSyX81H7F4HBJXv1ajGNnY+NlxJo2kqFce/X11Yk7g5TPDoNOaL7iOf
 4GRGnFYj5QoR0YjIyXQ==
X-Proofpoint-ORIG-GUID: ADHAgZDjiMKV3hp5dE1Q3Uq2K5PqOXq1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9uEwMxrSxrJx
 IjF2v2UW4TM/UdWugasnaJQUr9nBdD54G+mpoee/7bvEFa9Tg+PZbzzpLIEX0zMe4aNEVjaYWlc
 jYyavP5kzurwam35CKIXqAAGa3eq8eo=
X-Proofpoint-GUID: ADHAgZDjiMKV3hp5dE1Q3Uq2K5PqOXq1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..308c05cd6d1a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,53 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-cam-icc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+			 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+			 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+			 <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CORE_AHB_CLK>,
+			 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "iface",
+			      "gcc_axi_hf",
+			      "gcc_axi_sf",
+			      "cpas_ahb",
+			      "core_ahb",
+			      "cpas_fast_ahb",
+			      "camnoc_axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

