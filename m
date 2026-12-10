Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918754;
	b=SRwUMgbp4TZVmKqshxC2+zxpjNVxYHMvUuCYhJgdvnLmJNlZemFsMg41AJp3Tp1sOjcA
	 URpM3gEbNlYCF72Mgiaq4N6VrXvw8chxtGYEaQ3bx5bGxVlJiV/KkXNStZZH8dKGJSznv
	 i30pIuoo82Hd+UPqUohEOr+FxB2ehuvk4EyxWDFKU8Un4/or38jZSEyiMWlI0sTU38s7a
	 AHAXabeiroBBJjJ6aRct1g5FLFhp0/1052HN2TvgSEFgvCzZb9pWHF00zQoYcS9L5BnCG
	 j3Su86FL8uvchBFnoJrw/FQ7MPBPK35dX29s4S2CD83vsKndXAIFvpjf2YTsf0mY4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918754;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=a+6tmimrCj4by3Mw44eINlqVw2OP0HiFTZ4cn7VQeDI=;
	b=DogRO6WKy55RlqXPczgJteZBzcCMbSvDt1iZXVezjOfQ3Rs+jhTJ4woS1n+Wz0XQ7TIr
	 yHrlgLjtDkY7N3aXKwyEBPUItpfqcB3ZhSbeQrK1I1wGxXhjyZ5AvrvJWGm3NM6O/WAK0
	 6tNauA4oodaGVu9xP6CrqmQOjQcfcaCwwDYfxdBp883ZlyiXtC06Ryqsdjm7/OJ94zUbi
	 7PmvlLDCJLX4hjERWsLBl9hTEBFtlAJ9hyvbEKH88BBSpDpdDKAoOJH7J8Ozg4qrDebOF
	 07XLGac6g27LxX4YtWhKbG40rI5UmLOduL0+Qi0vIVSQtaOfdwHLxTvS9FD8ErAGslA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251E2606A690;
	Thu, 10 Dec 2026 16:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251E2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918719tbbbb9672
X-QQ-Originating-IP: WxvzCWfS8y4OFMrFZ1SeW4PUBZwkxBeeswaSbLaws0Y=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14959120718463076674
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:07 +0800
Subject: [PATCH v2 01/10] firmware: qcom: scm: Allow QSEECOM for Radxa
 Dragon Q6A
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-1-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=sophon@radxa.com;
 h=from:subject:message-id; bh=dsIIgpAhk5JJWeCSDCy2RF1bOI8nWLiFjAionASXv2g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3fWWv9+buB5dNLTwI1X8rgWu4YzifXeOm+uz/Yun
 nXVikUvOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAExEsYGRoak75tnx/aXyN666
 flG9IflwAl/D4XdMO/hnhHMx3p3o85vhF9OX7XmnjbcXxJq1VLzkVpnYocsaHXs8Z/+RN+3+bR6
 zWQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mn3klJKgtIusSY4/4qi2X/xS/xaoMxtbDArQV48Us8ecQiA9sf9upoJC
	Vn4WXsfaIZ54bF7xuT7ONF80v/F7/IWMHcJ+FExXkA6AlAGrQf77m8hvL55Tmb/Nhs7KqVO
	gK9kJjvr0XTbTjpgOwSGILpTDH/kouJnVAMxj5ABiIR1t7BbwZh7Jzb4H98CqelODM2x0F0
	dCXfQ3ZOQXnD6DaCQ30NXAOG/3/RrnnVydQBfnxWZ9rIcVXy3eGkPHABh631FsfL9a6/3U9
	POMTcqJ54c4C7WAiSNX3II7mkU3ENlop3WTPuNkcQ6BrrXyBGInNXqBDPebiA61x9/xuMpq
	tM745daBvHEXcfqbwqFhoU2zWZJSnyt2Hi/cQHobFYymRynmSG2HM9gzhOrXlsXT6FXibhB
	9wU7piVNgNhf01AfWazZR++38vPHFUL+pY7M+1mgb7HMtF+WhBIEKqpa04M83as2rFYUGcX
	uBODKhxzzta4ziaIuoQH+3GBWPzpbsyiVhBBbSnUajkWSHexWHgjVFm2KkA7rd98uJZmUNs
	ftRdyE2EqSgNjcUW1AkXzWN4SYCz04QQzS/dX3GZVzOpcpd8Gszl7EyJkYli6Akfc1V+4VS
	hco1Ci2bkWZzT8ZJBCuBEkHl3ih/PVCw93HeeRNP2eGmiUQ/3cc7LCylvXtdyV5kP6SDPuo
	uoO6zkwMoHMJnDyFqwmcijVLnVidyKuA8wGnMGLBPmva4Ly73dUV1BuOmXLVWupr2ZZDS/4
	9uBQLOYMpxZUZR7KO/j78324ibGaC+mykBFPFGOX7Ck3ZMQioDdAD7oCmcDz4zyKr5hac8s
	3BnIj9X6pvOMu5vMTP7foL1Q0nR0m6tQzNFTSYWhP4WQGuzFmXQaHfsTbKbku7Q+C6tRkac
	4VKNBtP4Pn8hKCRxCowL0krZpcfMHky8Ym48EQ7q/2jxOaY/O6x6Oc0kAFq/NplQ0zIdUsb
	2JMyK2QiXehoFmoCc6lc4sH9lWrcGPScJCmrqFLQzJh8tbDnYhsygSoaSs7/SqJScF51Sfh
	NJylnyeA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

add "radxa,dragon-q6a" as compatible device for QSEECOM

This is required to get access to efivars and uefi boot loader support.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index fa94eaa020c3..d25919cc7dd9 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2271,6 +2271,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-crd" },
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
+	{ .compatible = "radxa,dragon-q6a" },
 	{ }
 };
 

-- 
2.56.1

