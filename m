Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397680;
	b=MTSH0NLu2gCdFIiaZHgRsU9MqdsCOwNAJ/Gul2Lydmq2Tx6tTwr0dSF2YKxQ4SA+PHL0
	 cY+bhhEp/tKpiL3EcEpyIBgX2ksgxwqzoNgCgMrxjnmr7OIIPdTdY3TrE5MzYXl9ZRYY/
	 PpD+9+nu8sts6Fnw1dDCquyMtix7kpcZPpOTglR7kOR0YfECehSkimXI175R2EHflgf48
	 QNLxwvMrHkL97C0+GC84XnLAIni8TGcD3Dp8NxU38Z1tecpesmXefUB6ATMA0/8LA+TcH
	 xpu5OLQ+zVH6awLbk6CPlLjz0++1KzUOlUKfY9F20a8f5u/pihuOruYGuujxozntJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
	b=I+BuAVqhrHiQoCdrysl/qNXrox4eIE2QVxrFUN0j8fcsPI1yMqbV+FSlop6mVYmmXoZq
	 FuXZsuyn00u2Wc8ViHlpej7LlGriebS21YtcUoBFTgcEJk2nFgJYr1GB3H5eCCJWVH9vL
	 VlUh9muh8cxGvu+EShyCmtqqF3h7j0npRitctwFKd3fx4BDXVjGm3ItiZ0io+iRhrh6pn
	 h/qE/UNjQztAKRhxDBCgUWHycvmnxJd0yzEhPhy1EQV4Kl8RvrSF8Br0hDFb3/Z+3rYr4
	 wSFJswcHRC4Zv060LejlOjO4krRvRO2LixHdEx2HrbwBukpXBsarbvX5wxX0WaYVDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aoam0N77;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F2C606A333
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F2C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aoam0N77
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlZg93014558
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=; b=PVg2tx3G9a9h7zGA
	wMcDbYEWFTzWfUf/6SfiVYu8vbeSs58MU15GrPbD/XX/c6+N514RSxJrYXYrNNZF
	FsTlJ9NsZAfCJcg9vm4v815bNxPTYdwQTO0aRZXgBIQqYmAWqCfxd1ZODTEjpvF+
	nxZzgCC27B0CJvzTWNxj2RiEYiLA4WHW1RT2vb7mMnPPpCIfU7/yDU2hh6vBorTB
	t26ZhK6E6SBOJtvcfWKNzCSccspRy97S19VW8jqQaYjDWYlwkir+gouzbKZRwHUk
	DtQEuAJw933CUfgTNhnPo/wPSkggrEaQCQf3aacwzXVVGOKUHFwGYEc/bnN6CMA/
	uif2bg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfjwxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso278937485a.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397678; x=1799002478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=Aoam0N77+G/HU7PJYoajW8+vkwki0TC8qT9V2MGYA8pP1hvobDanWBL2lDDnZEPufD
         BrJNYJCzBNeImCuz7UC85qDnwBk30p2l+DNzq1tyjx89qZmPF6cUgw1FajeRwZOxaQnx
         1elbDQAi5jiIL7B4l8H/r4TULipOSnxlwZO1x1LflydUJjbjkVUbEuaa2ulpO7iFMWGU
         IDw+vmqKYqPt/RkoAOyO0fbU4oouYSCg2cpHCgDZAqhQMD2+j1miLD13RByvxzY0AtmM
         GTRZUkELXJdMd7XANwl7RxwdTWIXMu/neE1Ei9V1+ROHZOJusQhI+oFogulbQIYNZuJw
         Ihlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397678; x=1799002478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=WRCQDDN4BEafVA2W2lhYDsi3COk8r/8Bm80qloopLb4KcY8+TtVBENzYVHgY/h+nfu
         M0JQmhIyrPujc8ugwW4VvAjOgnAv/lodUGVQRPEoXD3u/EDnwVO/sTXeJUSYzlcWp9FX
         m9s0PuyvpF8awUZbwZoQbVYwGbf8gaFI12SBWi7/AxAiDMfqS2AHp3sF+9OLU06lq108
         3LbLarz3LHBklkGLuhQK3GGmRD3qyn80ZEXgPpIckucAM1S/QgUuDxxWZPEXyEamF2QX
         WfGMZEvRHdfETdHV2irbajSu6J2l2ai3pHaHv2rz3r7C4PvbV303TQ5vck7Guy94iItU
         kfUg==
X-Forwarded-Encrypted: i=1; AL+hErHYLQQYdkmDHo8+CY6L9BbQQt+V91zImF1IY+ZtlDt4sr2yNX2erBBBwyTI18qfBtI0qgMAVn/czPYS@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ7SjwUtQaDCNkuVlDLlTYcxSxGUl0L//mGUTeWXqjb4opSBca
	McCJPjtcLpl/mW29Lt4SRnYGIAJm1bFjxdmEHe9dv19bQ7Gzg0+0xa//aS6DPA3NpuDSSqaeURU
	3r1e0RgYUchk1mSBCckm7BAYJAHSmgVyghXRMxlrOqMIZ+kIgmxEoksUF2Duwe5RF
X-Gm-Gg: AZFdTZffABqL2HStsYDPsm99RJtjcvh2oGwzmBtsvzVT4Qi0gBqyLkT00ea/xHfdjar
	Vz70ZdpISlKH/7r0vsSsCXoeab8cc1Of+xyLfFgXbiMEieKlVKQ0K/9e9ige2LGbENF3RX20jJp
	wfcXjo1KhCwbRWGYTL3aNsau4ZUxLoDlBUpdEABj8M1SR48IYSU5v6IxPTp48swrReHgTQg2xym
	z1uqVIoKosgwvRCf+Pu4EUc2prNGKvs1F8ERvbA7ruex9uhtG3XXpz9d3Pxj/FZUMTCCIFZVPlU
	YE/Gj62xffX+Go8XwvVjsLiiXicBjTvpJ6gHBTU0Ieav8gpx3g3nxc1CPWoC9ofWiHO9g6vkslC
	C0ZfBcJ40G0l823rqF8oNqEs6apmr9E8+GQTiW8MRCO8nzrMBqw8KkrE0GCXdHRe94SJlwDsM+7
	VRQKwuf/QkFTxrwvfrqA6TRJSb2R7sjEuWILguXjAPgrlLJbQsXPw1vPmAGRPfwNdpIi2piqT9
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175993085a.45.1798397678626;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175990585a.45.1798397678208;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:05 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sm8350: expand UART18 to 4 pins
 config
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
Message-Id: <20261227-sm8350-wifi-v3-4-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGZBJUJr67bWyB9wjmk36uPSsJMgKsH1VQ1XbwwsbSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Wsq4MLXZUUUl9n/W8K/etxmeeD8hnvpOdK
 0U4BkDEI32JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1gAKCRCLPIo+Aiko
 1Ug5B/4tCFZPN/+2iamCqx0wup9jmmVQVgMxubdnKEDDkpSjMdkaesUmUhKX7pP0c6y8r0zFxV1
 r+NaF4x/GoUExXpQTT3OLdRHUohoHoW6Y1CyI3QhleQjvOyhCrdkJHWfgJXT2meAbiJozgM8+Ho
 eKBtyn6zuYWZMsU6dyCMhaSyQPB7ZeIRkQI3JtxEfi6pIrbI8+p4XcTkIpA7qxHKgT4dimsihI1
 pThwjTMJSRcrSnpwS8N1+fL4SogSqPphFJSGQg57UmjeF8beO/T+tRiWMeM44dRyqqtkegKRBtl
 cFa389a+PDsosjCxG62EOmGPuW+4FbYuWhov56uqPBlKirBC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXx414d72FxA02
 jDVAoKpaYLOi/YVF8HS7SvAlFPjWQ/wUKEsMx/PGsLyfjmPbFPllY/AAS8DDep94ExDbNj9JakG
 +T98TmtSoU86fRH8XcXNb14bf7216LqpNK96VeWPohrmo4R0etFiYx6l6NOsLnukHaKHAmz/ZP/
 kfN18aFPtayxTWG/XM3Wr8eV+vVaCCz6CjG72iAe0PtwH5lOLfvr8o+RuotE1MqzI+EwQun0TV+
 zvcZ+YjVOFVyzcZgm1F78VkzsTeKpZTEzULo1LG+wUD2RwW+VyfBArX2JngWD23YOvrAA5Kyke+
 x0sPmROLpNEXHunSKpTzFak21xeaeIVUlaRYCwXWjydqkzfy9+xgHkeYv1qpUXOQWMnI6OxRIOl
 CSNFnnv5CKUJoIubsl56fdc4c/+Yz4NMZWEA8hwRuO0Yc3NPcaV/XDEv9VnfjxQyNwGYwZtNYL2
 VptNqV8R4gGLmJphZNg==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b315eef cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=GNmHCbt0ONPBLg8daWUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: _mE7rStZ1Ljo3lSkfOqasG_4JOWgso6F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX9wUhvRBC0wUw
 K/pVogOUjg11oz8b5hzAnK4fmphhtuwVkhIVlXOCAab+7hk49nxJBPqQNPbRrvon4PGWkIq2a5h
 RKe+4EVshY7T1RvkH2UfE64DljBppVA=
X-Proofpoint-ORIG-GUID: _mE7rStZ1Ljo3lSkfOqasG_4JOWgso6F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

On SM8350 platforms the primary use of UART18 is a 4-pin UART (targeting
Bluetooth or other similar applications). Add all 4 pins to the default
pinctrl entry for the UART.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f664..f1cd8f4aedca 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -3862,7 +3862,7 @@ qup_uart6_default: qup-uart6-default-state {
 			};
 
 			qup_uart18_default: qup-uart18-default-state {
-				pins = "gpio68", "gpio69";
+				pins = "gpio68", "gpio69", "gpio70", "gpio71";
 				function = "qup18";
 				drive-strength = <2>;
 				bias-disable;

-- 
2.47.3

