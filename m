Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975010;
	b=hL+v3VSIsS8QpbfcwdCTLY+flMMNOQc7J7oP66v9oPSSvF+S/wuKIHlmJQbInZeuXStm
	 BocLXowJ1IiAKLaScyWVJUKt/rB00WWfMBKrhMYx6d/OK9QDqm5YnGxUznnG5PWW7QLrf
	 +2LaayxWJRTOryO6flDgmc5aDLGQidW6H7+Rm7V7/7WfcA4ajaCIb09tpOBUS2YvJnma0
	 wUTcvV0QyVQd+d3eTtgkWLJdR4ucAaSGPZh3CjghFEdxl/yqpJNyrCy+9gBUF6OR0mEJA
	 bxXLqboP1oQTfOg/OGTV4WYE3uX6tEWNRcSn7nnr9Tpyo4ldIlM6HFWsUQwZn9j9TZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
	b=Cq72NDexsGtBLBqpwRV2vCykSuDdAjd5laC8e62jIDtssb1S2h5p49jPyOnJeQDEN/Cj
	 6MkFEijQ2uyIhtgSF/P2X8PPw6AkhFU5m90ocFpGeeBFuUJiQQaxhbPNAiiSTTEcRl1uf
	 WC4ozfQbMc9zWC1tWhdzQz5fi98hHhJAGJAOS3BZeqby4gCOKSFeDhJKkM7/koNz/x26t
	 PxSyJoH2dYME4wRpQpAq5SbHUkQMeT726qcp4QRowLNhVv193nYuQ6f4LE1OVdIE5EqB1
	 Thk5Lb2MX9XsvDiln6rcsq9tn8ytDZUPMXrukyc0C0pT99Nhl06rC6BW8cpzaPlVf4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3EB606A68C
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3EB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so1344041a12.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975008; x=1798579808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=laceGLcxqcHiZbN6RBUxbOXBlBN42qqHXZqS6iBBtA03cvm5sIIX3hV/B0SLoYTMgH
         /PBxyWZ8NOwpJTugwYKWDo1PBuAnjl4MYd3zrrk8/meFOTx4Dis0gQE8Ho9oi+dgqufF
         OCQEnC2P/0D8KOtymg8ImepSkcRkyoy16MEUhsv28Zww0EFpm8ejgv0SKQdNTwhpW7Ug
         vEuX20ftuscpvpKlg8C/lBqIPUdxS/AkEoedXB49Qr+PABv8sedk5XIi3VUfH6oROelK
         XL6GkKJXOsmXyST7px19/eVqdrzdGc7LnKN6/FIoUxOpOEv21Y7XpedTlViI+8BAgXjs
         Rbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975008; x=1798579808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=s1lSfSj9CDSR9p5aO7pr10nAQ2BW1/bZSFAckMqQSfm42hCLcREjDm6xeqUSsp1w4O
         75fjBXB5BYOIXwqAXth05RWoKC82x15MJ23pLzq9ZrcSFmTNUKW/sN1ffH2zUP5VZVf8
         rCoVLomLmjau6z67F/AsrLwNrTSInXxMkimw2Tk5tahzRH1H74D16uObnGDT/Dsmoa7K
         R6ycygZi9pCa0VA5ehpgq2HUP58wO9jX7Px5SL2ATI6DTitRIgxj0eRop0vZw/J5c3WO
         gZ+YEOnpdmgNrlAeRdfeqrm+3I6E6CEnzuPWwRhHGwS6C7/y3Uk8MZhdfV7vLxzCL0kL
         QaRA==
X-Forwarded-Encrypted: i=1; AL+hErFIE8M36ufK9rM0uPyy5lMFDh+pfH0mjr9z5zbJpXgoz07mcSxAcv8t7D13ZoqVvzQMHpbxM3YFnLAX@vger.kernel.org
X-Gm-Message-State: AB4q+uG+DM7StzNtVCimH5roPEy2KfdxhPdQ4azQc8/hL3euI6k/9hrA
	TxaaF5qutNlZcKZOIuuEZdnHhEH8Yi/8VR2B3dvmHWvUibtadpRbP7qtlApJBoUbYg==
X-Gm-Gg: AZFdTZct+vTF805cNxcoIn2TadoMfaSberyxUSkjzm0hphlbhusXYlFxq4l7yEs7+o1
	CBiVdztzUdZVWToBAWtUCClSMb+aTQaiWz8XQhNMdiB75IbdMaEMsiAGV3TpBLr2LT+cUmtc1vq
	5sKElz+aKfsTeagvUDBbYLFivwlxZVy/9EzQ2jAFoMbRdLMfyZiEWoZPsVeEhzXbJj95TMk61FU
	KI39FtooZLQbwPgz9TTAYiPU8aw7M+vkqSu+6zlPAZm0WLWyB/d7L64yoQtb+P6S2342ir3Tk8T
	dsr0mjJYvi6boRgaXmcoDYC4mSQCHp79zx6Y2TJUyxZKuG6wPcUUlNC1cx5321T+MLSzIGs41lG
	Mcc0j5rOY5aYV9bhJtKfBGdfAufOe06T50o02aLo8I39azRAMrDieUytV9zqVlW2YMvYaikgjcH
	GXa01p8IQzwleT3G8FGxFJvyGpvHhaBMHlvPW8WkIfSel4llIpWYz0AJ8Alw8FE9hAJXpagCcEs
	W6yuiKMKMwgJWCsQepQiy9XUknHG6dn1K70Lre4Q/L1cJDBClD89KXPFLDBqDkbpiWKfG1HNyAD
	wZ4tNWL+ifqiqFmnsW3O/nzNlIjyx6rKyen/zN8u/mVjrXr7YQ6Us8BB75WDt4ovAar0ik128E2
	kxoacyuXa5EmlopvnndhknEtItT6kA52Gyy+gFnmKfxbiqo2BQpu8IIXPUyZ+0Hg2g1F36urfMH
	zn2DVT7CgOzrYXDi+bg5we5D2v9RA+eo9sA/sgL3UNjOufRY5p/pSAOU1SGiDhO2fiUtQMW7RfD
	uQiRVz3FIWGfKUtTVqGXqD0k/9AqBl48IxLXIte07Uk8osqQE5oaHaQBx+rKdzFLeKjz5BMNY85
	r2valXApOPXogaKX/wsZtVTAo27DkXYfpOcOwpQmYwvI/xu0Ga+r
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1877054a12.18.1797975008479;
        Tue, 22 Dec 2026 13:30:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
Date: Tue, 22 Dec 2026 22:30:00 +0100
Message-ID: <20261222213001.1600696-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The binding names the USB3 PHY PIPE inputs usb0_pipe and usb1_pipe. Use
those names as fw_name, so that GCC resolves the clocks through its DT
references.

No device tree passes these clocks under the old names. Keep the global
names as fallback for device trees without the optional inputs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/clk/qcom/gcc-ipq8074.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-ipq8074.c b/drivers/clk/qcom/gcc-ipq8074.c
index 68c080d49154f..d8f3c87b2a80f 100644
--- a/drivers/clk/qcom/gcc-ipq8074.c
+++ b/drivers/clk/qcom/gcc-ipq8074.c
@@ -929,7 +929,7 @@ static struct clk_rcg2 usb0_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_0_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_0_cc_pipe_clk", .name = "usb3phy_0_cc_pipe_clk" },
+	{ .fw_name = "usb0_pipe", .name = "usb3phy_0_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
@@ -997,7 +997,7 @@ static struct clk_rcg2 usb1_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_1_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_1_cc_pipe_clk", .name = "usb3phy_1_cc_pipe_clk" },
+	{ .fw_name = "usb1_pipe", .name = "usb3phy_1_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
-- 
2.53.0

