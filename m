Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118808;
	b=Ek6yEq83Pg8LnD0Rdz7mNIW0HM5KN9AZOyg0MQdtp7rWd9U6VNnb+jICdAKDxMzVrT31
	 6/Di6S47NTNO+wr6u0u1Lt7u3GHvuwWJ+9/sc6j2/KYCkmgw81nXA4HNS4fsGgzDgZVzE
	 gD0u+epliprEEuq6dbMvAyfuaXRknUGHSRDKFxXxb3WRIx/L0oLcb0RCI3lxu2fMVSVX8
	 XmM1MHTxoa+lp4SKcagQXPMNmwNgsMzmML8UHm4Ri2beZwSKfHncDqoRN7N/+uxwZB2lO
	 raGf0Ijg/AI2VJ05cSRidmIuycBKPhHctRmev2F5zYkEhFZvk60JuVcu+XBoHe6ohSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
	b=4kONK/JIpSMSstpfbBxwbBA2jX9URcE97MxpH8mjzb7WcA0GOQDftCKhs7tuyrv7XdKg
	 f2yfpF4JF+PMHmuRbdC9JrC3PqktJsCjzG1nIdbemy7kE4KL1jeImugcD8xo7Ned73mmd
	 I6/FpVRli/PWmQfwv+H4fqrxxYBnGIcqVfvK1qMysVWsySzVW1O1rV2u0x2HR3PqtypAO
	 GppUIOROLtmZJD68Xzp2rU/HBC3jFvQzKO7Xrvo1Liv6LCKKtgLuxQEN+6DoLuFYP5XVY
	 BzUlls5fPw8KZ6RjJ+Oe64bxl1of7V77eTcHNoNAakoKocz7Ulr6xVfbzIlSA89armA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEPhgu8E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPApaPi2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1D1606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1D1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEPhgu8E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPApaPi2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3qFt3283172
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=; b=jEPhgu8EEBqLEIbk
	f5gBWC1ijFiWzCBgoZnXtf7RF2dR0Tyxj6lhYCwybnSRk4UM/BrVtB3eM+ap/mwr
	+OPxTt/JBAGm1mGYwWMKmHjj4axHRuL5TCKRzi8PxblgqAz1P0shvZekbeiqTrKm
	vQVeE4P0TZwDi/iHTQRN+ZG6wJKJ7rGg4xTqsWgjZV13OgYFxnP7+hVwCgYHA5O2
	XoFRTFo6H8SMmX9E7C14Eih/6B5GIpEvW195SHuKqLvuAajRE5DiZKnlc8Q6SIa+
	ChSmYI5ks74lIPookuVYdJX15bWcoCf0F58oW8jeCyJCYxJqhCX/v46vUBBadZnT
	OAM1Zg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72kcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2677981a91.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118805; x=1798723605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
        b=hPApaPi2mYZW3DqkeSCBraYjZB+64h2zG4Dii8uIuXNMan2GPoy4XWNEeNHbGDu8Kd
         HeCZPSa7qtAbnUcjUGFeBjP5dHYwVQVNqFGb1No6HY7pQpCGBfQl9tJIDAiJo7wyIqxr
         7Nc5uwqhAuOHNdE36v4h4jzQy559aj53Qcsth8nh9JHa5mvo9fDGxqlyk0mPYRrWsdDG
         dsxAnebMpv4L0Y/0o/Gjl0n291GpUNUc3uYirjFXJieyNNTkE17ilELywDjnoUkzdwHH
         wD8XPu9irHU5HLOw3NJecNemtyojgaLUkbqMUZYoOnX92zSdcnAHpTeGqR8ov6P52PB9
         B2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118805; x=1798723605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko4q246CFRwLdfXeoePTiUrC3nqLW4OHv9JuWMXZll0=;
        b=xjj+m8PxBPW/rgOHqg45rLrGQ8jDh2ViSjfi6Q48RGEYl+8DvAKB017J9H2hpnAeOg
         OaltOpDM0PK8T693LipM5a5w7hR70RVtR1Q/Dkut3kgnA7y2Dg97OHvVsBnzhyjbbWcn
         xxVLa0k10EvCS6caJ8yXPQ4Q+FK5Pn9VuiUeLeUSHV1CDaWWZ73b3t5DSjoOOkDmFL/4
         SeiAKYdl6SF/DVidYlDbi7XnAQ4tFHYD7moeuAJiJlwPseVxoc+Fr5Z8UAnfZgwO9Axj
         uFMZULRXC6OZlVMRg9GSKxr30OmSJTIxPiMVlUWo2Nu/GVQjma1fSOFlfp+5rvQBONdG
         65/w==
X-Forwarded-Encrypted: i=1; AL+hErH9qrcxG3bcqbnA5GbbynM3xwUIhFMhsk6BH8MTg0LXMyhfr5PMkG06oXCb1Caj2JGysSeWI09ZsRW7@vger.kernel.org
X-Gm-Message-State: AB4q+uGKehtz9lfbyWgOhgJIDbyHblJE0HVjaXy+Q3O5BZfxtc1eEk+O
	EH/fWGEP/qdgp50yNEmR6HOUQ9unMJw9ntDNXwFQDvTRMA3+fkptUFKck1QcOuFRXTdfxcSSyTZ
	S4m3gRviFdWn+H1p5WKW4U/bjkCFG74XbTuYkR6Znq0WAjKSsuo+Mz7lJEA2fbFtd
X-Gm-Gg: AZFdTZc9BpahCLWND9yGsAEf6tpW+1CU16YY+cDJ4Q2DxL5mfgRQMFKOc53mn8DaHQZ
	5fO0KHZgkOgxmr5PtDI0Rk17CJ11LN74j7NlSBB80JKQBxNstNviu8bsi8qoGsA6BtyV3LoMXxL
	IA/j50FdqYh0ii1MpVq2xSmRNpfH+glLgTVOLqS4ppYJQkQ/ImXUf326DlxaBi3XP9/+//JuBzI
	Kx4eJGqgfD3qQJyr+AM81WSkYq5n2Q8mxUq5ynuNbpn8SLhBW2pIfnQKfJ6h9BC7LjzOa1Qoyzc
	+sTfHuStIUnx8z628esV155TeO/lq8xJqQhT8CWfFpPUFAIEDIOkgsER35oI3aS0nSGGm8cPy1y
	L2AjzxvP8oT/jT6vUWd6uZky71ySKbmGnqnZ/E77ilX7qGJfCqndJsTbYeTA47ez19ZVWvULHJd
	Ln2vgJhUBLh3c2wpu0gQpeh5+ZvAmHgUpDiT6GtwhRuDiV/ErC1vuLufP2NbuE/t1MB0hCQgN/U
	TQ5HCFGVg==
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr7709915a91.40.1798118805149;
        Thu, 24 Dec 2026 05:26:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr7709897a91.40.1798118804691;
        Thu, 24 Dec 2026 05:26:44 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:44 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:54 +0530
Subject: [PATCH RFC 4/4] arm64: dts: qcom: update SCMI to use new mailbox
 encoding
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
Message-Id: <20261224-mbox-v1-4-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=5701;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=tOIBWSi7lWPUsuYc0SIiIeH5qGHlWdyROevn9jNlWwg=;
 b=6bWqy98LZfiSrCN6rUCp+GieVizkfMKrHNUecHHT7AtUHM3durGVy2ykln3DZl76OXqnsuntY
 LD/qHbtaq2zBZ4a3hOtUcPpMNFU/JtwGCok+QqE6/It1m7pvCLwGKJP
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-GUID: Y1Cmk2mi9jM_8-ixbUy4fVGo9_gKOj5O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX/R01YeHfnjx2
 pi5E3caUnCQGpjCefHvE1agmQJm0lJR186hUFv4N67B6rZ0vIJg1KkETN5OogIrUcOcOeZnXuv6
 xEvGGgrSFHzqiL3o7TaiE35tnO18nb3nMm2KZH8r0pxF7a/0e3WPsJELJmSe1pMQXGU3irvr5oj
 Bbtmpv5YN6d3gn9BnV0cwQJOl5rQ9BxiMMwQwrrqKNCSw2llspEYkM4n5SuuFWskySJLUXv3nAS
 BgjyRJSg6aMHM6iNQ4J5kuFLwNkO6KPX/ECK1LDzlMtmfpafxqgzslnqPROyQHapDKG/l9yo+yM
 Wjc6tHhVSo8iyzXto3emtUPphL1Yz4n/9/uj6+9SC955A5luykYGpT4baaxraaeOymjYTBu81tG
 JKtHcryry886mC/IDvzsLJBegOjdfTi0kChmGvn65fs3PuGm9ErcK2qF5jYa+akSAr0DPtSK4c3
 1v+CpYc3leSIIkjSMHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX0bH1ylUke9QN
 UGjuALxCalHgEUBYuTqr5akkrsI4iKX5Umr5luvNiAtiCqIRbwejDjiaMUl3kF+MWa1CrO1yrR9
 xKr4HwGBdGJmyohzuA/6rIbRDjCNJZI=
X-Proofpoint-ORIG-GUID: Y1Cmk2mi9jM_8-ixbUy4fVGo9_gKOj5O
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d1d96 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=N_qI7lMjragtr8ymgcIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Use the new encoding to update existing mailbox clients.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi    | 4 +++-
 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 4 +++-
 arch/arm64/boot/dts/qcom/hawi.dtsi      | 4 +++-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 4 +++-
 arch/arm64/boot/dts/qcom/nord.dtsi      | 7 ++++---
 arch/arm64/boot/dts/qcom/sm8750.dtsi    | 4 +++-
 6 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 65a398c0a992..c29bde8ff533 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -18,6 +18,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,glymur-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -407,7 +408,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri1>, <&cpu_scp_lpri0>;
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..0e80e048def1 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -16,6 +16,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,x1e80100-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -336,7 +337,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&cpucp_mbox 0>, <&cpucp_mbox 2>;
+			mboxes = <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 2)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri0>, <&cpu_scp_lpri1>;
 
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 6b0a0ff0faa4..bb3f2f35c4b5 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -15,6 +15,7 @@
 #include <dt-bindings/interconnect/qcom,hawi-rpmh.h>
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -219,7 +220,8 @@ scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&pdp_tx>, <&pdp_rx>;
 			#address-cells = <1>;
diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index e48a179d0722..44293b770f81 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
@@ -230,7 +231,8 @@ scm: scm {
 
 		scmi: scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>, <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx", "rx";
 			shmem = <&pdp_tx>, <&pdp_rx>;
 
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..e36a8801b722 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 
 / {
 	interrupt-parent = <&intc>;
@@ -351,9 +352,9 @@ scm {
 
 		pdp_scmi: scmi {
 			compatible = "arm,scmi";
-			mboxes = <&pdp0_mbox 0>,
-				 <&pdp0_mbox 11>,
-				 <&pdp0_mbox 1>;
+			mboxes = <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 11)>,
+				 <&pdp0_mbox QCOM_CPUCP_MBOX_CHAN(0, 1)>;
 			mbox-names = "tx",
 				     "tx_reply",
 				     "rx";
diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index cf947acc5760..bd868b53fcb7 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,sm8750-rpmh.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/mailbox/qcom-cpucp.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
@@ -225,7 +226,8 @@ scm: scm {
 
 		scmi {
 			compatible = "arm,scmi";
-			mboxes = <&cpucp_mbox 0>, <&cpucp_mbox 2>;
+			mboxes = <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 0)>,
+				 <&cpucp_mbox QCOM_CPUCP_MBOX_CHAN(0, 2)>;
 			mbox-names = "tx", "rx";
 			shmem = <&cpu_scp_lpri0>, <&cpu_scp_lpri1>;
 

-- 
2.43.0

