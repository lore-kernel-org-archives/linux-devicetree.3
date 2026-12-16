Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398414;
	b=Tty2qkSJUnvRTwgxQLjg5qoyZK5tgia8hSVWZYokJB09q4trsuMNvPSjHF0otzFSsN4N
	 G6zaf4oMnmzWcOUbbBP5q8udz5SERtcr7YQsy1SxQqwzWk8JhRwD7MuAVUCpBUuHAFyzC
	 wo9hFR+h1IKNQqVklDGa9T7PpvhVIjjqcaIrVU/Bq0dJrGD6zr197tIKitib8vtCeDMms
	 zyux7EYfww+cju7f9QwWxM/9J2EJtPTRPThxgOpNJidgSp06CSBGxxPlL4tUDNqABU6US
	 /Kb0Ggkng53k0ZHpZ+5LzAVtzj/fmSWGix9LuwsC/KvwXaycA3vItAc2bv/8F0LaThw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=t+pTMUHKHZoWFUaoP1GOsaW/YES/EzCQZbpCYRgtTxdlo8/OVOKbk9OwtuyqXxBpjGaL
	 hu4/kZDUhFIjGbxBrvm8rMkPojptEUdusaTAVsx20woJTzhoObNgsk5ikwoAdiNTuj96t
	 WkfVDmyjyJsPNWR5L8r9lcFd+emL+rz8TuIrvVLdkPk5Vz9qncmwviUjvFHc+YK5mylAh
	 EXkCmt6UWU/yispJ8i9Vdct7NsmzUYfQAbfhV/mDgNH8FTsYifze/Hm04P7vzmXyCuDnn
	 XnJKYvSGhQxrp8qohTtfx8zJblpyDyLgYliEsGT6E9oIP9HKMvq34jspKGlZQRfEofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzOn37Lz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C37C606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C37C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzOn37Lz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKff1573669
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=Kvnf1zMknpKJRHbX
	XlsoMKTLrddprGqHACEOygT7JNHBK1XQGEbCoWzwUqQ5ZuYC0JN9XLI9wEurTfgZ
	mIwoiZfWIsmt/LtLFWVglcM0I9mdwLewehLnCS0D91vy2WJr9eeSA83O3CNlMsVs
	QpLsFD7YgNdKki2MShULyoedRjP+aHNNvGgnjYvwD7avtUEYqvxWEB/EkTGcOXpT
	sRFLDvVsgHDucFm+uopcBUOM3U3BF7Q6Gf1PnadWGT+6zYcozvdpNSl0x9guiqJF
	7vmYqjrFVpc5/RPCCuZ1aXdf52oKQtyWgpLkFbs4cDi2pyl+er7ADvtfEVmDvLbo
	yHmSIg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8u1jr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:20:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so2022066a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398412; x=1798003212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=SzOn37LzDOf5RUq4xHnmoT5/Y7v8u5Vt7kcHj3hCmv8jqw7pKneanj1Z6wUio1RrSJ
         n/aVGyOL2YJRgLWqyTd8Uh62KQxc8L6v9ZZYFQY9aL3il26CLEoADcNWeYScQpuHXDUT
         taRfF8n/Yzugk1yOQ5W2nFX7EoqeOcwoCz0znk+Nc54ccnLOy2RS1cNdbOcarkJBIoKa
         EALuxZ5rrFZxLCQmHh0q2DxUnj9fjT9pvUHr4pf3PCUlyNqyAz7hSmoo3+0+wKbndcvy
         XhDF/7hVqPjsR22XsIjCBfxEKfB8+kInvNRjZ9nET80SFjqPI2qP6Wde/9lcMuk7WPlC
         E9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398412; x=1798003212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=Jf7xEG40DPrVnyIaXrtCXEw8SpYFKhvTaiaE3LZzUtupCvevPErlPGNNxYWnPah6gh
         dcuuo5DlsK/P5io4yVp9j9fNMh+qbvkQ49lzq+1OusDrlDgOURuSOhjGga9ZltVnKt2T
         jglRTVOe7IKWDed1RyhEeWsS1meYCraKm8IMlGhwMQhHXIdnKfFrfls+0fUVngXFV5gR
         Br7yImjz8n2b6BlDQg98eeJAm7FUYuqnVjhQ8QIpS5CqrhyGj7sF04dyN9IDITwZMDHz
         ooayT2OpPaSTbm5qggwcxjgyIHJ7AUPfqPCbfk3KpXQOryzYbVQYZJ7b6TkwjxM/cPxv
         VBFg==
X-Forwarded-Encrypted: i=1; AL+hErGrrfJOx7sMWEDgtFo/cDJPMNixvwTnysL8V/aBVqq48+YUWgw1v1TCeUvAZUEcn+DTp92R3pmCntPl@vger.kernel.org
X-Gm-Message-State: AB4q+uFDpWOx8/0IvHtinqUKBsJrPHCWFLvyTgaNtkq1mZby0ktzHWxN
	NABz8clVedgeE/Xb/NN3Ao6b7sf6LtGgvpY7xg264iKb8WcvdB4WWzmHmXEA8CccHpGb/MBY1yp
	DJdPXpGTsT2NTH46BcZhS8p1VVRsNIVrjKjrmgcQiR8v5dIxjFO1OcqC/oats7CV9
X-Gm-Gg: AZFdTZeuiy7oVmvVL2rH8Lc5RyoCLUvR7LuCJvUBoKoj9XXQptGmKDRlL9WaQ/ilEsP
	3f/VNb1RxvpEPM5gKT52jRFUpSeyDP7zf+HWziDy2att629JUubbOb36w48yO4KeQdDeIkZz9xe
	QzWb/ZAYE9cg+o3KuYuI1hCujJCnSWNFNZPxabqHWpdS0aSlDQdykOODyvx03V6Gn2I5lhbNtXf
	p//PEjHqeyWqb5F7y1gKgvkMIzvUW33lsiiRYNpKM6egQLtc1Aie4LPNDNKHHvsLNYAmvyx/HWa
	opnQxB9tP2tBYwnD/8oqNSkbWo999PE626MIlODQ6EIAoRi3RYgrKa52UiNEk5LOmdGZyLDDXSR
	2LGYcXM9XxCZY7DWTyGlwqb+E+q0iIVh5kuguxohxWMgXjv3Y2yZDaI4H/9N+KGhVMLLfYLm+9W
	8kLrAMHGAk1jVLUCQ/x+AtdjhdT0KqjCCIDxrZ+YiPZ58gEzLqmQ==
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647327a91.15.1797398412011;
        Tue, 15 Dec 2026 21:20:12 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647288a91.15.1797398411404;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:20:10 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:58 +0800
Subject: [PATCH v26 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-8-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=rkqpOxU1QMyCWJJmfU4G+s7PA8FyHpRRlGJFttSqGo6XeA091j0uopbAl5IYY1sPl6zAuhWXK
 Q0PTiYopM8qAW3oDjYsfCN2ugScfP/hiH2U8Mcg/0xL68ZPSFoarnA7
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b221f8d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: kULzwHBzjEQRzglzlB4fYdPKMTRRBtc2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXzSBGvagFRFFy
 yZQYcK897q5ZrQlDIyCcJGYv0N667m7EYOyRF8aXx99rBhBSwcs5H4t4WhhDhtJRPdQM4uI75k+
 L1u9OS5ubU8lm0O0xH6hGkkueshPlgE=
X-Proofpoint-ORIG-GUID: kULzwHBzjEQRzglzlB4fYdPKMTRRBtc2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX3vinKqBtu+3G
 3aILf2KvOh/b4qB/7h03COIbY9pAZmxaYDeU2i+bmpUeIvNHZ3Pd6dfBPjfUnhIAAtYb1FRPn5B
 txvC5pUPRH6K3U59kOQS7Qaa1bIb3a4ySYLNx4dhNAdGICMMf3O+iVmSAxwG/rCGs0mS1WKBcCU
 20ilmfwp8gwxqFpKeHLzZ+PM1bKkXF2BV5NYFeeLgYFwm03r/BljVUuIjEY2B+9xuvflAeFJYbj
 byKtBdPCFe+YAj1E9gwvnhJGZSK0bqG+A4Wo6slvnbjiKJdXEjJkguZU+aY43J6REkVyvgDc0Lw
 uVvyhUhRauCWlc+JFzEvJ4L9/qV75ewWEx4N8CnFB8dCwxtehRlsojnvwz/Zibq2w2jezuOTept
 R5GdSl4G6aosQRExrsLPncBPMhsnOMbrlf/mQIsG/ayGdydUDI+3Oi4IW3ZNYrxkVMcr+lFxJDg
 oNlN1Qmz5pEW+TegXLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160020

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

