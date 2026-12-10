Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918760;
	b=wPuYaKNr+NdAUfU+6s/CXV3USLbR6k9E0W2/bYj7WUD62rv0vk9+/3Hl5eqLWTf9FIzJ
	 mTks+ngnmZDAITGOEMF0vGyZYlGnyuA0QrOCKCdG9jk+JWBcl6/JEEvwqzo5Y8SMCL7BF
	 t4p8P0WDQ/4sJ7Cqzlpa6JA/UqMqRwEhJaJYjvEEq96SXA9QK/7cjsqnSHUF2vVtJ4awl
	 4krzG6XkKEQX6XDNM1q4tgWssqH60yC2q36b4Q6O6oFzHeL/2Bx+K0b/eEoToJULi/vqb
	 M8w9TQgbdLjiwW5+KxpLMUpGEjqQid95heMIajV65JvBUdCA8V98BIP68yaELNHykcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918760;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=qEmIqU1Wn0EX9VQWxgoCwWsQbCEb3kybBcTh9ypQy/4=;
	b=FSqHUuMvIdpSeP8PzJ5NkaeQzElNTxphNbaDZLKwQhVLiWBlVCL7WS8vtDa9BnV6y9Y0
	 mh+mf7pzVsXIvsN+7HRRzEBVWc4umSNvFZrYriJu86Zt8UDgUMPaG5RvQGYFy78M/2DIc
	 tOoSfemts/uzGMpTU+lIsA8yBAL2TQi8LTUfY3QgjQu9GaPVAt2be4Ery2RzYeUg+ICcu
	 VadqQpwVidmyuwHeMhbkk76DQZAr2/+mn5YHl4dnXLQlvy6YT+QcBiQuC1vjvNhPICW05
	 lQ+KaZtRmiYL0TtcCBlNiTU5oUV6rG9YLP4SCRGeKIl7aoZQYc60kj/F1I5eymCADDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2C7606A685;
	Thu, 10 Dec 2026 16:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2C7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918724td0192fab
X-QQ-Originating-IP: 1VwQOCFgEpRkodh/mmYVVlXa5+rJ0TeEEYF+2tNym7w=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 576852689443966733
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:09 +0800
Subject: [PATCH v2 03/10] arm64: dts: qcom: kodiak: Add sound DAI prefix
 for DP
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-3-213d08b9c7df@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=991; i=sophon@radxa.com;
 h=from:subject:message-id; bh=5OMKqCF75b14IO2b7H+WtmmG98fax4L/ZsXQ1x88dWs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3cGc5XZv5zg+nC9kvnzG7nvwnVCi9fGR6lb+//RS
 ey0zrDoKGVhEONikBVTZFGIZ5jLXpl77alYqR7MHFYmkCEMXJwCMJFb6xkZtvXqCezgKdS5nrXC
 8tX1KbrNW9/LW396MvHaqYUnr+1O0WBkmCvIFDF/zVnVKa4xnx2frXjtfclDpzQjuMrUyO6Yavp
 EbgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NkLA2q2LD2290vwaYd3hpjDNiDZeWhzJ6OLcfM/J4sySgykIsZXygD9n
	M4OMN/gQmZ48CAJXJFwiD+mdQj9GMrw9TQgVmefuvxwqAShRfZNeiU0R2keqaX39WV7qWzH
	+0o2MkfvhiUag2SgSS9Axq4XGkjH/pCXocrwVQV7IVsuljqcCLm3anPRR/T3/oGEys2kJQA
	gAi6PyhmQFjw8Kfvj2MDkBu+8jQadPYRhIfJSnyFucEP1Xj6zhtDuUg08LeGAlNrFXtSaBx
	VogMlSmEeBEREexpEbReAJTmWXKjHMDLAXa3ZOyTYYO6BpUyTJT+H7Dc0DWOB6/vJoktNuC
	XhLHatTmOVKHDZRzq0XLMY68TAbX8IkFplQKn8hDIcOVdhgi4FQ9UnVe8OY6oB+62JBaLSk
	0cBOmTtiyhqQXXf7vfcN7UQg7D7hItA8P2JZ4LcGq2hnjxKLmGC18vLu1sUGnLoF/DBEAhg
	Snz6/FRzCkgqedRLOLvl71jkI5f2juVkMgSNs+9Z/YVDswI8AU8462xusr2Jb3tQQ+qSJ41
	UbJ06S7bEKHGt5YlpEHcYMWmR5KDo5QLzrdPElWqi15g7tNEbHhjdxo84WZEpzaHfQxUTDe
	B190RNY9vXNu2YWZUSOYC/juHkvTL8MgoOtqvVvX7JDpsotoodS86oxORSlWNoQXa6t38s5
	Oxee4AvcqyIrASpGAPsg8D5Jx74/y0aLmSQ6H0bDwamj3jvA3k7SE2KbbLaQ95f8Zq3Q7YZ
	j3SxYWRH2umgCj9hEIo9gPxoltVeaCA3cgpLKuFsDomJ1NhJuN3oE2vmQIFBFggsVq5g0ka
	g6Sex3wo4DFKgFp3BLV5cfnKXCZ4ARChdp1zBb5UWsgYLdxJGOvNd7+6k5XMYDMatwWfrmN
	qr6daRMgQBG9oZNJ78SEKyigclF68/mNdu4TAbp9FsfdWVlydYgQyHTy8Fw9he7xHqZSI7s
	AUsjxomTGc1/iA4nKZCa16cDIw4O2lAr6E9OJC5Q6T8eVmMIste0eI0wvwlvRy2Ge3W257h
	tJY57pth8osLggOqjQz2lcgYbqZU4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Sound DAI devices exposing the same set of mixers, e.g. each DisplayPort
controller, need a dedicated prefix for these mixers to avoid conflicts
and to allow ALSA to properly configure a given instance.

Add the "DisplayPort0" prefix to the DP controller, as done on SM8650 and
X1E80100. No Kodiak board references the DP DAPM widgets in its audio
routing, so the existing sound cards are not affected.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b1d56f0b04bc 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5738,6 +5738,7 @@ mdss_dp: displayport-controller@ae90000 {
 				power-domains = <&rpmhpd SC7280_CX>;
 
 				#sound-dai-cells = <0>;
+				sound-name-prefix = "DisplayPort0";
 
 				status = "disabled";
 

-- 
2.56.1

