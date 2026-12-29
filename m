Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566290;
	b=N819npckBASbfp8ks9D6UN5j/9VMwWeWRMe6KDKpmerb/v/55P24YK0O77U0ScUM7X+f
	 MtZ5sjDBeL89ii1BanS531EKiziqBnPiJKDiaERGAA1XctnEwccVVSTec6i5Er0joMI9B
	 iK0IwpjW2jJHIzPNsJAIPzcSuIN5bRFMANANhY9uiTzgdzh2kSj1e1YN+KAilO5U3zlKi
	 YKy4LneaFTG0nIFVpYyJ8UfhaR3IUdhxfQvLg2QFSOyc1KE1LxqfFiElaZgkajMVkI4cx
	 JUJdOOQg5IQ4PUq7tY1QohLjZFZsf14JlxPaR900rsUJPpK4zufgfKIDtucXyLeewiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=;
	b=jCPbvNieQq3AxCLCTUBrpHppzdgp4WHRoW0Pe6j3KcQ8D20pVRim8fEDlpo9M5Y+vvRh
	 0An2D13rd+iqpiUEM5YAndTIasCnCdEuxxAg44nfrY9gaAtp0SmejVqohVF6RWg3Te7IP
	 56dqCRLJXuj8HL/Yv3a40e59SOuMPWwYHnmiLaZhNHg7/IWgGAWtclZbqRL3fq63C8Oa+
	 BKh5C5G79CbByUY2kOKsvSACo7NgV3gHSL++gbATvlegF1+55SrJY+0QA6w0yRpDqiCua
	 OzUD4IHtL78sJSQPvJrXXpoDtuQ/vr1IXAOtzSYoG/zPNgqRXmnKQ4ffXYq86ehvIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4zNLroi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fKc2/yv8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1240606A6A5
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1240606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4zNLroi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKc2/yv8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBxMW663001
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=; b=F4zNLroiPwzguRVC
	lAeBE4FX1jcKV/J7nWXXacYih25FsPBmuhay6lee9NE9YOUvGKlsg42+InT12+6g
	xT/m1RHe2Ru/8IzvkEDE2Q65wvy8E+IIR+xS4bGweiVi3n5iyaayicAkkmW5jnlc
	2fGg8ch85Q34y+K8XLyPb3SR/FYyPjPrCjIPd+D7uejKK5zxQpIVPGwrpHOkty6w
	EdT85kNn3mAQMgZWxbC19bLmN1pvbiGKpKvSD3R3Vo/rF4szHsCucMlAbJ0kU6nf
	rq3FHxSj2gz1GHh8152wI/YCaY4OC4tRnMEM1JmTNrHtUTdOBxFo/b0VcytjNcVg
	VJ4AcQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8nwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9547fb7cacbso1282014085a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566288; x=1799171088; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=;
        b=fKc2/yv8BBTYJ1ZhEPTWUong548S8HFj6EVbg6+t0IZkfLN0tXhuwiPm2eQJqmZE/1
         DGuSmGCmAb5HVg8tyaq8v0TmQs9F4XVq4HHcufxI4mR+u2cXVhERUZj1+ZMLi3Ruec1F
         b745q+hXqYBYxQ4Is6N+cDzffpK84QqgsDJC8IV15z4V8Kib2TEbImg8FvS7QYOd0OsY
         CJyZV1Hu7tJiyfs2pZUzJFB/pHdEYfFsbPwUkxXijlcrhwfyEqz3Wqe7u1uldR77gEzq
         IblYg3+bYPiQv3D48X+6/fS8QripE02OgAnUQ5l+BuVraJ6MgZy0VXZigUEaMpKsHyhW
         3lzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566288; x=1799171088;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=;
        b=OX+a+H7dqZNYsWfkD22H00olISFXukrbvD+CJphRWONx9YzcP+g2tDpAo6Lc4Pn6t7
         knzSfV+4kj1G634KHGoPkWOfOpUAYpeC0Ywh0z/C0lLcBbSF6qLdUtn6rVuDMdWqedrx
         IYpa7S04/lNI3JiEnngP+EMew20EF0X36NI8Y/7dGrg4AqJMrhAdhybk+yVVm1kKHL58
         MhvWdGwlHTbGsE2KrCheUldoHfijBhhSwJh4qqFzrWMaZfXjmtLWR6VLpifQdtnLx/fr
         XYw7jT4YFvmX/pKeIlxM9429u76uoxaDJEHQ5RT2xDYerIj+HThKNi94hVb+Io/q7+35
         Jd/w==
X-Forwarded-Encrypted: i=1; AL+hErE43nADVueFHjljEOVbUGRwJMJP205i1hk6Zw+zh1aHk1Fpy4OViHhDEYcjn+yKazreb4Pi27R5h8Nw@vger.kernel.org
X-Gm-Message-State: AB4q+uGTI8TQifuZoH0rX2r2mocTflfmWXs8q4TnSMY5KgFtLhQC7MBZ
	5LZZHFTQiVhIOc9n0ReGHam8nZsv54HGXty13K5TMQe4+0sbNWuvZQyqi8pJpJscIbTkkztb2wE
	Ftf+34Su3KFE5+rc3GCHm3xdRLvLzhk3oIUZE6+KRReNKyi2Ov46Q0cOmGAnM6Yzs
X-Gm-Gg: AZFdTZdQVPlKkRTOEjy1iY84dalUHjJFWjlSb+U7bPrrXDiit9yuHDWxbvY/l0crVYF
	FjkZPt4dYeymNpnfMU2nQQR6ln9HsoMdk6NWdYrQbWwnN1SiVKK60q3U9oCfoFTwci+QBCFkxxJ
	vCygX2pMt3GRjY6EESYIm4U76yvxULsgwJAskEOxDh7UDea424VkGsF01ZHHAU1aTRHmWyAhfHN
	KBgt+L0zFPz2QBkf9zoAho3VbfSEw0XaTAARuYgtsyFaDNKLcWMSgO76mfjiV/CWu950DXovVRF
	Rwuswn+54knS2K0Z5Z2BnKzvCIJfwjU+I5D7BRJ97JQuNuO7qvU0Bc4ort68CFv2uCkGmuJeQuh
	wNDhG4lne1X/YhZuNCMlFnbNIDdODOzQrFXbMHsmO7D6f5q+9GH68OF0YuWCLjlrBeyysaDb/09
	Uscyo3bdvEAwkO0ggp/ffmPbqJ4Oh5OqXqJWI+lMSZIEXhiJoaAR2tNr1ZnDlpql1yBkgzJqCh
X-Received: by 2002:a05:620a:462c:b0:951:66e2:4aad with SMTP id af79cd13be357-9562ba33ee1mr4512897685a.76.1798566288010;
        Tue, 29 Dec 2026 09:44:48 -0800 (PST)
X-Received: by 2002:a05:620a:462c:b0:951:66e2:4aad with SMTP id af79cd13be357-9562ba33ee1mr4512893685a.76.1798566287563;
        Tue, 29 Dec 2026 09:44:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:22 +0200
Subject: [PATCH v3 6/6] arm64: dts: qcom: msm8998: add the CPU BWMON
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
Message-Id: <20261229-msm8998-icc-v3-6-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2176;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=p89zgbsQu7B/hD1Qji2jufG4QNo6163UVrNB//Rz5k0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/GBDeuzcvKve6M4DzYLeLRsqfMgf/WIZr1ID
 jVWpgixXYKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxgQAKCRCLPIo+Aiko
 1bVEB/9AiG5IHUyEzCSSwJzxYH7126Nw4ZxrrFIbkaBjqYjYsh+0u3ayGO5oKOYuCziqxfZxfdH
 dxJICCEGe0ghLf0Bp6Iiehd2w6GBeWnnBlNfP9S8ZXJMq0T0JZHDiDujekWacY+3y6DMeYA6HLU
 OtTIjy2yxVTL8hrYLcLRBbd8HmNTR6SGAci5E9m7E5zU56DLorPKmOyrOTzW2YAwQqDJSuIXLNX
 sK7f6/VoovmKOzGAC3Wh8jIT9WUYxspaCNL78AlRpDWPQ2qyJqoO6wlHBEbPQqXjibLo8Uu+EHF
 W5ynvyyu3/8vYv29j4OVwB8kKttnxzv4XIm0nR38n7Z00RBW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Mf6KwZ51Yg2XKBMuVwWudgqeQnpjyl5u
X-Proofpoint-ORIG-GUID: Mf6KwZ51Yg2XKBMuVwWudgqeQnpjyl5u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX8udgOCVOwa0v
 ir/3wWJ4+iZ6HARjixfkPn5G/gskeS9Ln8ff2tctNoJGHjOSB7CmUJAr64TNwslB4NbHSbDIJs/
 2MnYkVLf7LdpBoIuIuizopT50VQaM/zqFrFdgW1i8GfGq+4my+sXJamFcndVzY3jv/ePlZRerSt
 CgPRowE6DNmoF8nxEvr8ssRUJtXXDI4WKX2URhKMlgDRPgoUkovbv3KLOVHPSigweVYN6J4OLZ+
 p3+DZYrOix/AvkincNpaDxFf7IKNN2wSsvlqfM0nwTqYpQxnpA3TRap7BXgRnI6XSpLTM0Qc5IZ
 ER2c+XR07BARnD5oEHZzc6iCRFpb2xvbF5tLxRd2y8+qDg97j3zFaBc0/mCcmk4LyvXVzzwXVS0
 cTm79qIzv+FUdw67D44tRe43tUaWTMpinOHbbRlRCgzixRwhUse+qQTUa5IXLr/VjGMlII53GoV
 f7k+LPqjA9RvQ0BbFbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXwsenZsK0K4Sf
 tOqQcZCDAYwS2ypiPh0YkgmRuoJBU1fxo+rAB04tx+WWqEk8GAN8GxGpCaY/VGgKsfmaHu1cx8v
 2DEtDXdViDUnFtey7IVgXYkhDOCf87I=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b33f190 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=qcCgDuncDsGDHNGGdDgA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

The CPUs vote no DDR bandwidth.  Once the interconnect providers drop
the boot votes in sync_state, DDR runs at whatever the other masters ask
for, however memory bound the CPUs are.

Describe the BWMON v4 in front of DDR and its CPU to DDR path, with the
DDR levels of the vendor CPU bandwidth table.  Like in the vendor kernel,
the vote only applies while the CPUs are active.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 63 +++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index bf9dcecd8981..627447437634 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -861,6 +861,69 @@ qusb2_hstx_trim: hstx-trim@23a {
 			};
 		};
 
+		pmu@1008000 {
+			compatible = "qcom,msm8998-bwmon";
+			reg = <0x01008000 0x300>, <0x01001000 0x200>;
+			reg-names = "monitor", "global";
+			interrupts = <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>;
+			interconnects = <&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &bimc SLAVE_EBI RPM_ACTIVE_TAG>;
+
+			operating-points-v2 = <&cpu_bwmon_opp_table>;
+
+			cpu_bwmon_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-0 {
+					opp-peak-kBps = <800000>;
+				};
+
+				opp-1 {
+					opp-peak-kBps = <1200000>;
+				};
+
+				opp-2 {
+					opp-peak-kBps = <1600000>;
+				};
+
+				opp-3 {
+					opp-peak-kBps = <2400000>;
+				};
+
+				opp-4 {
+					opp-peak-kBps = <3296000>;
+				};
+
+				opp-5 {
+					opp-peak-kBps = <4376000>;
+				};
+
+				opp-6 {
+					opp-peak-kBps = <5448000>;
+				};
+
+				opp-7 {
+					opp-peak-kBps = <6144000>;
+				};
+
+				opp-8 {
+					opp-peak-kBps = <8136000>;
+				};
+
+				opp-9 {
+					opp-peak-kBps = <10368000>;
+				};
+
+				opp-10 {
+					opp-peak-kBps = <12440000>;
+				};
+
+				opp-11 {
+					opp-peak-kBps = <14432000>;
+				};
+			};
+		};
+
 		bimc: interconnect@1008300 {
 			compatible = "qcom,msm8998-bimc";
 			reg = <0x01008300 0x77d00>;

-- 
2.47.3

