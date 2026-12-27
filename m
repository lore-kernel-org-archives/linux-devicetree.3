Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361223;
	b=uFIwsQlwUeftAFBb+nt4HlZE1gjFdsoFfWOidlHbgC2Tyhfz22fD2iHTYwbpGOI0PNmK
	 a+pICfTjep0xF5+VLiZtcKGYznrp0S+F1EwTte1YudRb8ehJ4Z/hfCAGpuTGOODIfuMeb
	 3QaZalDIRU7fzHhXaPkgQc7kGxrdsXqBTbnIcMsFzad6SDAv2lYs5b99VbBPh+k0qxfdd
	 j47umPCIYb14j7hMYyi9UbrSkvUO13uLj4DVtskvybDEBfw7iMx5dg1YrtpErWdoHdMVy
	 A0tsbCPtPekmR+80BuF8bLqKJaUGjbxKNPErZUgn6TOR7LX2HThViDL6IaFmPX+mUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=;
	b=tKU1X96HWWY3rAaDGKgb28sDb44Lo72qN6VGTeLvwDFwyhNiQQPwnqdr/y13NSQmCYSX
	 7PPv0yqToHenOqi5sMu1f3hIELQTRjN7faCTIIugP/QQ5WZL8CJSRVACmYMVILeojbqZ5
	 jBUYw2fLB2wrxhha9Wrex9oJP1AmVthcB0Zkj5g7AOqg0sBeOvl88LUdDPyBknfFuLdeu
	 MZZuBa/5+wa98osLXo74aPPcNnPihiDhFoqckD3P+q57Wx2AajemVbj+OM30P+BB9vNcp
	 Jp2AamhyJEgZ1OMqnMQxt5eU3XSpnUkaufFNN6fzuAe+YPqeGINgIkjnb8fhlR+FLDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkn3vwA6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AWw78NPd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF8C606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF8C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkn3vwA6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AWw78NPd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7us7x475278
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:47:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=; b=mkn3vwA6WWpf/AjY
	FqP5V9OvExQigbE7fmUQCPveQWeevHEZG5BTFM97mWkdVgCY08vkoa57jXP+lxEP
	fl4ZcPROe4GbTkWv0fIy47GqGZuC7qixMLFXu+ECgnSsI1kwSeJnmRHoPBODq/7j
	xdhVMKaMP/7EHQpNyF/yVVhCL0MjqkeqDwmavSdbnwV/INimLX4yVSrYiyOEkpHn
	6T84dm9DFq1ZbVuiXActoz9uvamFuKtl5ZC5zWibQ0G6erVQ7no/bZoakCBxp7Qm
	+adcj1/nI8MKFLxpr2xs/dt6oJZpAOe1YuUcTC841oWB2kCwMiDJUHgy5BPLUFcJ
	oipHKQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39faagb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:47:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531f865af0so837895585a.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361221; x=1798966021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=;
        b=AWw78NPdVXCZFgAd4h2fVUj92Fl5JxEys2Fgvl9zUOPPf5C29lE4HPAJVTATX5dy2m
         H7s88yTspS0UTD+R/U21A4yDXJd6S1Vp7hu06LfCs++ALBpGNcwugnJYEt9E8OSVtOwV
         Bg4nLYvNTIPUu778zz9oT7SuswNrrashxxaTShN6qlj7iSm9NxFSFDH+JUF0+nKwoerZ
         ty+by4mA5nVC7zRPEdykW9sLe1prt2iXX+ZAa+B81IrW3Vq3FfgQ+FPmyXCFfsU6N+Lg
         6ypM7iEEYFMwDdND+QaGCdKrmGsMReXIrWNWARC4JFNdFnipOEgL7yOdYdGajHS6vYme
         rK1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361221; x=1798966021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxS+xRPRKmavvc7EuDPx2ZWhJNafskKfWevKWxwDsmA=;
        b=UjCfLXkYnZOvqltkrC7PNklmUTE/sYvesR8IMIQTuLa4HL4+zW/P/Ir7qh0s/iYJ1G
         wfM7ZN9Bc9HYRJshrV/3GPKauNnGf8luI81XF5VsrrzZshjR0tOq08cSk+cINiYdI2Fg
         v9SYvpHmebQJBHX3Z3HCjmEll972uAPa8irOZ3vmian5OkPfCmRSsGCEAMf3NcS+utzs
         ZO6PJJnt4bV2wbp1L+x67dcoxjFyPzV6BlyG76T3L/VxaqInGQh5v6V73REkg+dKNC6c
         ucrn/S1aIE1mToht1W7eWUwykLQ26xSA1WDZtkSyi8IFsEEf7AUT3KvJB93P3uHGd6NN
         bP6A==
X-Forwarded-Encrypted: i=1; AL+hErFllUNGwt+VHyBNmLIXoC1j7gY9J9Y8ptMwnwv3m1/Ggj4PrLq1+HBKaqcpyiBzxY7e0xVWzc8jCCbr@vger.kernel.org
X-Gm-Message-State: AB4q+uGeEnBeUHqmTGx52V1iOJ7HzhW18kw4H7+y6L0RAPdEUQLA9+2M
	P1gOeiZF8/xpRLvXzDsajdk24ElBZ2RphhsdP7Jw6hBazSEbd7k9Wy7zwesfmmLPHg8Vo0kVTAr
	YDdfCLQmOfh6c/2NZBJFvcotsalL/7kSPS46M02lJOfJghmcha50gMGM44259fUhs
X-Gm-Gg: AZFdTZer91OwtcS7JFpo9Z00aCPcaR7EgO7yUOCZofjaGyKyEBv6TdwmszwMQ5pt7mS
	T9v4gyaMyOdW1nPOr8+g+69e06sas13ZsLg25yWbf8LuZgqE01ixLHOC3PUUjou1RiyVYQBVS4s
	3++HHxhOENJwBycqeYC4dtLolEg8x8qY7uWzX9naYlFlR2YOfY1sZlrxc5C0ovM78QIPxiPBsG0
	JXAXDkIlIuskTsJ8ppH9SEHUtMkKcwUn8sCsiv9ROstd41zdON4sJnIpZ+WHsPJVAwhz8cpyu1/
	df0wq+5NaSaIo6Tu4aT73AkKqoCuNYXQ8r2o7FjWooH5yNVCpEsZNxwN484Z77SimlDbXdkOpu1
	Zqmjweiu01XIwzREM8l/4BXrjswJD+l0j9wrBUMNHtAqy3/QOAGmJWIybDqecWqVKPqAQK/bR25
	D8sfrD9qSXQ9YkjsjDBKZUGj/iROT2V8/ApiJ4z8HbTUW80SXkLwTDEYwokF2UVaFdIlgAigY2
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id af79cd13be357-9562b365f95mr3309072885a.53.1798361220634;
        Sun, 27 Dec 2026 00:47:00 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id af79cd13be357-9562b365f95mr3309069285a.53.1798361220152;
        Sun, 27 Dec 2026 00:47:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:34 +0200
Subject: [PATCH 4/5] arm64: dts: qcom: sdm845-db845c: Feed the IMU CLKIN
 from GP1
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
Message-Id: <20261227-sdm845-imu-clk-v1-4-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2670;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGy0jjwE9ItEpoPgLvwISa6fZZwriv8fMEPjbT9NQQY=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsw0G6g23OdjkL+1bDeVLeneGGOdSkBY236KSuZJVZbUIXiq
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrMNBuAAoJEIs8ij4CKSjVIfcIAIou
 fast9ahN9iVJSGW42Nb0kmPAUR/tfbja/su1jxcfuD7JFPKDt1/yH34qTlkwg38VPoieocaFuyz
 v2Lp/KcGKa+ha0DBS3ND13tHbWpRA8rc6hHPuxgZrEUkbSwzdlBN0AhVEcOWpLV35HjGSOBOlhs
 59KCrjFkqC9yY7/kHyo9Hxw/RjBNGA6VnbLv/UdHv8sEx1fEUKqPFkalpMlXIJ1O5ZFlQsedC7J
 kCMMUjIAgq5J9LV1AH6GzeZa0OmpfFK5adSWXZhx0nIIHgw/7HwvoEEGquRUM5qGCNa1+szwzo9
 0pTK7ZC+IzVEKseAVIr2p6fkA/oN3eJytY3xfDs=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NaiB989FSVtVwuZ4cQehPIiyh6gG5vQr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX5ok+AgdoIUT3
 byM6CQDuWfPsjjsMTyRFRLTqGOaQ960plxfDrulpMX3dU0h7EEGrx6MOhJ8YuOMeqbOpMg+52rW
 iBn+J4s70C3GuxA/SrrM1taX2pSyMcb/MD/gjuoXQ7oH16sjjlKRi8RcaumdiOBBg+nTslQNnxN
 XYTLHfVEJONDxJPlKsEUwdcCoLAzfnGsgrsOMHuIzfktk7eUwte7EX3RGpODRgGa1SGoMbCo41W
 n97TbfqfwMzgro6VedeTAjOs+nBTuH3GxHRHVIuPHIJF8JnQTIY6N5uJRBXG5o+LBJF0CovdPho
 1JB9hEaVG1x4B/d3e1GHwsRXMrrFU+dL9yQqwtGiCaDJBGmlPkX6U4uIpJ3G1qvEJKr3FFC5MFh
 1EV/tvTCcVz5W3DJv04LH21VFdIvg0YOPQb8QvVi30VfE2nZ0QU2vuYjZmbd2xQNyANkfWF7HBy
 MTZqYhkpi9kZqf+z9hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX3LEv70CveWjH
 Allqb/T49rGbpYBBb9w8wjSsJk5UWMD0f/bPxULB+m3dZnwMllFotWVScgHFZUCMz1oCmsr0eCl
 Zkjb7CdwEH42nk5EzxgXu1C/4JmHy9E=
X-Proofpoint-ORIG-GUID: NaiB989FSVtVwuZ4cQehPIiyh6gG5vQr
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b30d085 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=yKphVstOWoZ4IPxrfLoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The onboard IMU produces no samples: the SLPI firmware always programs
it to run from its CLKIN pin, but nothing drives a clock there.

The IMU pin is shared between INT2 and CLKIN, and switch 6 of the board
DIP switch (IMU_EXT_CLK_TOGGLE) connects it either to GPIO118 (the
default) or to GPIO78, which can carry gcc_gp1. Feed the 32 kHz sleep
clock from gcc_gp1 through the SLPI imu subnode, muxing GPIO78 to
gcc_gp1 only while the SLPI runs. With the switch in the default
position the IMU can't work with this firmware.

With the navigation mezzanine the onboard IMU is disabled through switch
5 (ONBOARD_SENSORS_DISCONNECT). The IMU on the mezzanine is handled by
the Linux driver rather than by the SLPI and doesn't need the clock, so
disable the imu subnode there, leaving GPIO78 unclaimed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   |  6 +++++
 arch/arm64/boot/dts/qcom/sdm845-db845c.dts         | 27 ++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index 678a17c805f7..ca47ea5d91ed 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -74,3 +74,9 @@ ov8856_ep: endpoint {
 		};
 	};
 };
+
+&slpi_pas {
+	imu {
+		status = "disabled";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c.dts b/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
index 02cb29afb246..79c9abc1b691 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c.dts
@@ -806,6 +806,17 @@ &slpi_pas {
 	firmware-name = "qcom/sdm845/Thundercomm/db845c/slpi.mbn";
 
 	status = "okay";
+
+	imu {
+		clocks = <&gcc GCC_GP1_CLK>;
+		assigned-clocks = <&gcc GCC_GP1_CLK_SRC>;
+		assigned-clock-parents = <&sleep_clk>;
+		assigned-clock-rates = <32764>;
+
+		pinctrl-0 = <&imu_clkin_default>;
+		pinctrl-1 = <&imu_clkin_sleep>;
+		pinctrl-names = "default", "sleep";
+	};
 };
 
 &sound {
@@ -969,6 +980,22 @@ dsi_sw_sel: dsi-sw-sel-state {
 		output-high;
 	};
 
+	imu_clkin_default: imu-clkin-default-state {
+		pins = "gpio78";
+		function = "gcc_gp1";
+
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	imu_clkin_sleep: imu-clkin-sleep-state {
+		pins = "gpio78";
+		function = "gpio";
+
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	lt9611_irq_pin: lt9611-irq-state {
 		pins = "gpio84";
 		function = "gpio";

-- 
2.47.3

