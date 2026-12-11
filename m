Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997782;
	b=EJwSyGWUkORn7jgaLC9It2oIw0nSN3QtrGrA7SYNZqeMNdxD87SENrnZsSvbCnKUb9d/
	 DOM22S32eCYSei7d6AyJg97Fob6KeekRnxv0jNsx6CXvS0Gg92yltUsbtXYy5p0Pi0W0z
	 JBJYyoqeUBjfaMaiOarZg9t8xPHVVG0qAZ++qPyKy1EjGNHbojKusYBdjCt3PYrIS0kGg
	 Y0LDJLoDKJ+XPd4w5c5uwjl+jx8UdS6mkOwxF+x/lCi4kXkuLdb336QX9eGZCG3OdsZrw
	 Dp5gVQ4/Vvk6+AYneIUDzc5J1v1kyMTqIDxX03GG4bd0gMvyuvUCu5O80mhDZqIHa2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hV4COzfIahwjH6zJofH6my3W5hnwncnFWXHe6Hssr5k=;
	b=gbA3uE89RXLqLLDsqNPtBePJGe4+q+gHDowaeQC2sDQiS3HUCmf8+LCiqNmn89a/uzqQ
	 ja/Muj/AeCEBQd6sBClDs5GOdodV92H+P6s/wMuiiIu86N2VVeL95lpcFDvi59EgOv4gp
	 H0WaVmgWKAsEFwvJhls2DM6Sk/WQYhZtIN+Sy59thMqltA7kQeBLaWMTCvSFuLJ4P/NSH
	 TrBATJ8Ge1Go/It5kC4cp3XuthTBG33eMunmfzsIRlaZsW8HXNcVwRrZyp1d2TwCfE7j4
	 TY6/dcB1WIlQKD3ceKJsVidK/YeKI8+KbbGPcHYeOvZchWbNi/ihRpD64+8jv1qWx1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+419ZYO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlVlNDYo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E8C606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+419ZYO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlVlNDYo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pX982019627
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:03:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hV4COzfIahwjH6zJofH6my
	3W5hnwncnFWXHe6Hssr5k=; b=o+419ZYO8720p4pUzznNAVpXFnaENl2Xp0Zp/w
	B04KKBPiALdu4bYEIc07tD2Ki0IoILpHbQsFfoxLPoxo+rPJWdhY/BOIqfujEaW2
	bXdwSiFYfKUxhfbuZmJSzS98d2yUUpPoIXhFrZUhizFTxdmjhrId3ElYY2ZKekZj
	ldcfjN+myjQTNkTMNRU5nhdWdJmi/iNabGLOC27jWxTYjxMbdswj3kNMIm2EgUIb
	9kVe8pZJTpHXer1xQZLUgyIvgdotpuWLIAN5JkpcmbMRZR1KtPCsDCxl1GXZX9VH
	wDCG4f04lzNZmds1SvwPYq6h4rsgAX/pK58vDdX9O0W7OXkA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uja8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:03:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-97e8be2221eso125410241.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997780; x=1797602580; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hV4COzfIahwjH6zJofH6my3W5hnwncnFWXHe6Hssr5k=;
        b=RlVlNDYo3ijz0DCL1II+91/gzD/oDNH3uEfClOTrG1PBby2LtW5jTW7CaQZZkYujZL
         qrtl4HpZ9NzLZu/dpcrL4WCF1kZW0A/4wU64s5TuNcNEgxSvgIKvG0wL1vc63AcRoW1o
         AxIQz0XkMgPww05HDpaV/k1/AkNoIncwgNZXxf8rA5zoAaZHojea7ft+MNGKHArLJwJ7
         6AjvvADP7jLu0iZF9AddaarTNpaiHPWpJq1f8OaZnvtVxT86ANu0bQ+sWk+0mP7zsqtr
         gv2IaNmUVQ/7Z2jI+MKA7tVbDCXJuqESCSTNvSuN13UiCIjIrzInlFyRmuPgkj03z+s6
         3EbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997780; x=1797602580;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hV4COzfIahwjH6zJofH6my3W5hnwncnFWXHe6Hssr5k=;
        b=a8e6HwBgdiZtlpMK8yQqegq/b1cgmogVT3ZN0sE30pCrcKiN8gW2M96c5kUMNLTxHl
         u1J8YS6AqkTA+lkuFvWzXgFx2ACEvZe/N7PG/gGy7BjML7AAZaffmjA2SoFIcwl7PQp9
         PtcPbyNhNHZhQTOlHfiuTdtDOwYKHN6bQDAgAqGzIjQQ78eWqMkzYCrU/LIH6CMJqzto
         caIAzMatXMCju8P0TdpU/5kEKEo0VWMdd1WF4/jmNc1qr9JzmPm7DPD8U2hjopgWijfh
         FLCddNiFQgNIAv7RrxsxBJcYtrvncbTvnhFuxXQWOCim0F/cjEF7gKUL674YU+dN+uq5
         y8VA==
X-Forwarded-Encrypted: i=1; AL+hErGqEa069M4KZyW7nXmRjuwN/iM82amtkr30141QSdWKSIWqKSz2WePP101tEmcfkXuDIpsNkqRxlxFt@vger.kernel.org
X-Gm-Message-State: AB4q+uEPKELgdTk4Iyj/X+lMLEHHnDuQ4HqAR24z8skf72tO0wLSxhxR
	aWxp457Kt/mpy+fW4LU7HJyX+8muqCDs2Ik215SOq6s0EbmlmzP1P/yaUPcY+tAF1muzSeMYGEf
	NUB+jUzqR7KM23mstKuYtaWdqyh9x60eHqB43qeNZlJd1zxMzEShPfv2wm8P5/Sp/
X-Gm-Gg: AZFdTZdYKI1Ol09kQ2ncGC29HfjREA4JBpahSRFRjDCvg/C3fXDsUn/yeBtfYStJCIs
	MNVg63jPdkTHf8jgTmay+t+gwT5i7m28rEsvdb5ltNgBxu7g0quOKXH86cGn5nPivXSMg+bDZF5
	zL9Mo/72G+KhVVbCI4yxWVlmzH43h4zq7Z8B8dhuJNWapDXYMmEY/SEVVBesZwHlSapdMMyEueg
	wKFvP9hzuKB0shujfRz/MXE6T0m3f96KF3x9j4PkpKXt+p/O3FdTuTcrzEtx9k4GnbDtjH7dWzn
	9u41Rr4sEq5q4VCmwrs3v39ZC2RL5CTHPdxiaGqHNjyO9sGRtJgqngLOSB4QN5r/edn7BNHBb/G
	LP1PeedJZ5z9wYqE9jloyhBOONdwpqDX2BkGgyumM1R9iC+IRqYcW1/JosXIKFqsv7g==
X-Received: by 2002:a05:6102:5486:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db733ece4bmr2098955137.35.1796997779867;
        Fri, 11 Dec 2026 06:02:59 -0800 (PST)
X-Received: by 2002:a05:6102:5486:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db733ece4bmr2098868137.35.1796997779101;
        Fri, 11 Dec 2026 06:02:59 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm55157465e9.4.2026.12.11.06.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:02:58 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:02:52 +0200
Subject: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe WiFi/BT M.2 connector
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
Message-Id: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MPQqAMAxA4atIZgMm1B+8ijiUGjWDrbQqgnh3i
 +M3vPdAkqiSoC8eiHJp0uAzqCzArdYvgjplA1fcEBPhZtfT4kEm4cYo6IL34o4QsbN1Ta5qzSw
 Mud+jzHr/72F83w+ilLGMawAAAA==
X-Change-ID: 20261211-mahua-t14s-m2-e-connector-8a551c074fe2
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6148;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=pmq2+WOV4Lr4m3YK6o5VYP5tHXP58Qw+pqWBpbKKCvs=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrHAKQaqkF4z55nApes8/FSd2JMSudL4wQZbxDR
 ceiS+m+9vuJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxwCkAAKCRAbX0TJAJUV
 VjYND/9NYkr1SjZdTzCMLj71xOscxDupaNHfkHi3uGaEX4+s1ZTHq3byh8nsH1hL5SSk7l/2Nse
 hzWdKW+sykGJFi6ak43zmp/1YoXzsoqqKtAGrSBnXWQDlE0iX2BVgfN0qUky+/gaL1UvMdOEIsn
 flv4M+Kyz6we0wOvG9HV5Pm3/qTvLRp3rmnRflVlVbWuoxEJt10/PpPTko9LorMLpeV5khELTf/
 aqtw9sAlkGHPACdLuTJ/UiEqLFQW/eZrmgVZIQGwuLSCLk93lSYdDF29HxjqCRJfY/g8QDRYjGT
 N1oLU9G6FKytkd8bzF2rhbQlyv54dOoflHBQhP7Zph1bfoL9g6+6sn+qczo95w75AUTDTXR1AoW
 Hef1ByRzFBpR8xMfi2+NO25LfmovuKSWiaX5NV2zO8ECKTJmjc26DuwhU+Sx5g6V2tmX888H1qZ
 K3drKvTiVwNLoji/InDLOK/2NydT2TVnNXdLN3IC/WXp3yvTvedc7DkRDVZL8iSmf1QW5LniyRj
 QSfBUOc3m6XfXH6IhOVEUAc/dustImEzdD0b4c6X1Fes8SmerNUtj3kNVJJw5luXphVDWYNH4+3
 SJypg+KD9ucWqqIZ5lr8K8iSnY4mPGp+SALtdWOQ1BDtPJb440+OwIy/48JkgWnamYi+07DlLEl
 kqxcSizgoW/3kXA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX5YaDWHfRDOMu
 Jp5jnvT7FYTenPt2vBjwpDfYS3J2Mrwl9hTm6wMG335FwFrMmp2T4vUJvHc0U5VOZImbOFrDYnR
 21euQjIjnO8ahod994TAx5I3GE01/BDiLdP1cGSzCwxpboMgkNcMCVIDGWPp4BDbu8ZtaoHkyUf
 VYAU0QF0vYXqaQRk1LAOFcrSgwokArb4tOdmnLcI+LO6y4ALyVJULGn+zZtT5ToTqBTViE2RtOa
 XlKG+jOuHpXrUc5BIQI/2UqTF/2IizE53glhkUfvu9S8GUr3FudEwIMfon24u9tumDcylaKKtAt
 ilIsGI2g/RNA3GM4DGxVVYSBGTy2IKdhcYoULQmN0ldf20WYufL/8pBrUxYLoE3eMtcIoPGFPtM
 yHHNXtdWSnUNlqYoTgf/v3/zbCxHzdgewfd+/+biu2ZW7oLHkSbKcbiBsXao06u0R3dcGqXRM8x
 LgVcsXbE/Rw22ku8KOA==
X-Proofpoint-GUID: yW7SLo0kWyB-6OjJYVVY88MsN6LR3F8s
X-Proofpoint-ORIG-GUID: yW7SLo0kWyB-6OjJYVVY88MsN6LR3F8s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX2p6SLwvXaGmb
 +bhknw1Xtes2gmavp8noaFve3YAlzGxaLslGrRBFFms9Z/y7uxWNOKFlyJCeD3UVVEjA84fRuGy
 UUmJ95mWcFau6EuzVEprfhj4QHxwf4U=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c0295 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=6gARF1vddm-LzTmPM5YA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

Like its X1E predecessor, the Lenovo ThinkPad T14s Gen 7 attaches its
WiFi/BT through a soldered-down M.2 1620 LGA module, wired to PCIe4 and
UART14. There is no M.2 Key E socket on the board: the module is a
shielded ~16x20 mm can soldered directly to the mainboard.

Describe it the same way as on the X1E T14s, with a
"qcom,pcie-m2-1620-lga-connector" node falling back to
"pcie-m2-e-connector", instead of modelling the WCN7850 PMU-internal
LDOs as board regulators through the "qcom,wcn7850-pmu" power
sequencer. The pcie-m2 power sequencing driver now drives the
W_DISABLE1#/W_DISABLE2# lines and instantiates the Bluetooth serdev
device based on the PCI ID of the WiFi function.

The PMU-internal LDO regulators and the VREG_WCN_0P95 supply are no
longer referenced, so drop them as well. As on the other boards using
the connector, the UART Bluetooth now runs at the hci_qca default
operating speed instead of the explicit 3.2 Mbaud max-speed.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Dependencies, all in linux-next:
- commit 56b6491587cc ("Bluetooth: hci_qca: Add M.2 Bluetooth device
  support using pwrseq")
- commit 7dee769b0cbe ("dt-bindings: connector: pcie-m2-e: Add vendor
  LGA connector compatible")

Both came in through bluetooth-next. The same compatible is already
used by the X1E T14s in qcom for-next (commit 01cf0bc93cff), so there
is no merge-order concern.

Prepared with help from an LLM-based assistant.
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 124 +++++++--------------
 1 file changed, 39 insertions(+), 85 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index b03b74ffcef9..8cd2682929c1 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -224,16 +224,6 @@ vreg_nvme: regulator-nvme {
 		regulator-boot-on;
 	};
 
-	vreg_wcn_0p95: regulator-wcn-0p95 {
-		compatible = "regulator-fixed";
-
-		regulator-name = "VREG_WCN_0P95";
-		regulator-min-microvolt = <950000>;
-		regulator-max-microvolt = <950000>;
-
-		vin-supply = <&vreg_wcn_3p3>;
-	};
-
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 
@@ -383,61 +373,41 @@ platform {
 
 	};
 
-	wcn7850-pmu {
-		compatible = "qcom,wcn7850-pmu";
+	wifi-bt-connector {
+		compatible = "qcom,pcie-m2-1620-lga-connector", "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b0>;
 
-		vdd-supply = <&vreg_wcn_0p95>;
-		vddio-supply = <&vreg_l15b0>;
-		vddaon-supply = <&vreg_l15b0>;
-		vdddig-supply = <&vreg_l15b0>;
-		vddrfa1p2-supply = <&vreg_l15b0>;
-		vddrfa1p8-supply = <&vreg_l15b0>;
-
-		wlan-enable-gpios = <&tlmm 117 GPIO_ACTIVE_HIGH>;
-		bt-enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
 
 		pinctrl-0 = <&wcn_wlan_bt_en>;
 		pinctrl-names = "default";
 
-		regulators {
-			vreg_pmu_rfa_cmn: ldo0 {
-				regulator-name = "vreg_pmu_rfa_cmn";
-			};
-
-			vreg_pmu_aon_0p59: ldo1 {
-				regulator-name = "vreg_pmu_aon_0p59";
-			};
-
-			vreg_pmu_wlcx_0p8: ldo2 {
-				regulator-name = "vreg_pmu_wlcx_0p8";
-			};
-
-			vreg_pmu_wlmx_0p85: ldo3 {
-				regulator-name = "vreg_pmu_wlmx_0p85";
-			};
-
-			vreg_pmu_btcmx_0p85: ldo4 {
-				regulator-name = "vreg_pmu_btcmx_0p85";
-			};
-
-			vreg_pmu_rfa_0p8: ldo5 {
-				regulator-name = "vreg_pmu_rfa_0p8";
-			};
-
-			vreg_pmu_rfa_1p2: ldo6 {
-				regulator-name = "vreg_pmu_rfa_1p2";
-			};
-
-			vreg_pmu_rfa_1p8: ldo7 {
-				regulator-name = "vreg_pmu_rfa_1p8";
-			};
-
-			vreg_pmu_pcie_0p9: ldo8 {
-				regulator-name = "vreg_pmu_pcie_0p9";
-			};
-
-			vreg_pmu_pcie_1p8: ldo9 {
-				regulator-name = "vreg_pmu_pcie_1p8";
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
+			};
+
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
 			};
 		};
 	};
@@ -683,7 +653,7 @@ &mdss_dp3_phy {
 	status = "okay";
 };
 
-/* PCIe4: on-board WLAN (WCN7850) */
+/* PCIe4: soldered-down M.2 1620 LGA WLAN/BT module */
 &pcie4 {
 	pinctrl-0 = <&pcie4_default>;
 	pinctrl-names = "default";
@@ -699,19 +669,10 @@ &pcie4_port0 {
 	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
 
-	wifi@0 {
-		compatible = "pci17cb,1107";
-		reg = <0x10000 0x0 0x0 0x0 0x0>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
-		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
-		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
 	};
 };
 
@@ -1019,17 +980,10 @@ wwan_reg_en: wwan-reg-en-state {
 &uart14 {
 	status = "okay";
 
-	bluetooth {
-		compatible = "qcom,wcn7850-bt";
-		max-speed = <3200000>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-mahua-t14s-m2-e-connector-8a551c074fe2

Best regards,
-- 

Abel

