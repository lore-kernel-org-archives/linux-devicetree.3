Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925852;
	b=XKQD19ZOVN88LGfjBt3dEVpgpUGl4ZzOe06rD+V2cLqQtRMmAbaCa7inLoY1oRyMXJod
	 Xk0wAKoq2Zdizn73NqyIjDR6B/QuB4TqFW3O4KMxTPLiqyaflCA70i1AEBABBEijBGJA5
	 6RgLuPGZ8TXS7iguZEiHoQz7SY67ySTWnv5CeQbZEN0aXrcTvLAAcocLdqfw9JUBVrGk1
	 VjiKxhdVZtrS5fsI1Hzk0WhO6XFp2fQi8y13REnq4u3Ic6WYv6RP/mtlF9Cup6G2UyDYe
	 lqEMqaTApwX8eb1FBvLCYgKxmnv90jVgrP1uoD5AG7mALIHgfGs5t23FRFAXWJ3L0fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w/ED2kBKtHUKlg1PcAeqL82RZDWKqXPpOsezjFPQJbA=;
	b=Ns+WpfvvGw1KpMSymlYJtqf28yIxjTsTvSdo2i7SUsQGeBmjEZ/6bBYP5ABX7ZrbIFDr
	 9+6flu1W0YYvxtUH1ck7R9Uqgm9QtNvAvio8YCRjmTK8+06KZcSAfQP/e2GG4DggqiN7w
	 mSv8EWJ9TfwxKWcWoHKCOMjlOQHQ1VtRg9l5uWxqeHiphuS1CwWyvCj2GF0Fiai/Y0IIU
	 zHeAjG0xy1yJc8abFQ7HoKHMPZIBlMFjU3MWfBjJrDwR+l060yiDNWiC40AGtJdY8J+Ur
	 4euTOuW7F86/2x3HhoRys6j1BHGCnfP2u+eLxj+L96vN4M/S0KMwrTlEYmrC6C7Ue3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kt8vvP1v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70FB606A334;
	Thu, 10 Dec 2026 18:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kt8vvP1v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925851;
	b=A1RVukdPw/mCjtNgNMpaqAKOhvjFIivUOvBLoAk7NJgMTtgJdBjh3zHrAoMdPIi+9oy/
	 /mGMCUf2tAjGxdSsxDMuRVDBc3eaMZpsgSYx4//MW17H3wpfA/VMg5GTzqjY3Md81DUIs
	 Orv8NSpL49Ccd04cTWyaxK7OunvN4OC0SsrjFDFk0XMCuwjXkI6/qZAB3R8A9ZU2aJ8p5
	 v2RhTQo5Rb2I6vT2rttCfwaUMpgmTD0ol6xeBpXxVieybo61No8GEcb2WGE0v55PQkzBK
	 cTfHQ2lrqfqURfQgJ/FYcj4rsbQwD62txGZFHWpD6E3yNhz+B2OPz3C+1LD59cPLL2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925851;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w/ED2kBKtHUKlg1PcAeqL82RZDWKqXPpOsezjFPQJbA=;
	b=knCvUNApjijNCnobXFojADQN8dlMaB7FQX50zNTbGnGRqCGuBMnddDUum+UwUxZQ9T6p
	 tYedH/IQV7L49yyMG5mGHvts77A5GbOUnxQfYFI7YYqR+1QMJ57WWIQuSCvp3yg4DXKnX
	 lLQmREIZnPxVW8KuEioOI8RhgL7iZYBuCy2eJWef6ubSDahyc83eHLKmzqT1Et5dEjwdg
	 ksT5GRLEb/gC0pjx4LJhqXdooQh73Jfioco5X38rKxiuaz+JTX4ZuOUJtvrtA5lVhy6YC
	 o2XFVLjyPQ4AtqBLYdF/RyuobLDYttzOF+mb1VWCscvPpAQjjbsVW0kcyHenYk9+V/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B76F1F00936;
	Thu, 10 Dec 2026 18:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925851;
	bh=w/ED2kBKtHUKlg1PcAeqL82RZDWKqXPpOsezjFPQJbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kt8vvP1vTJujqttkeeUIr/QZo230P4CIT6gDLcsTDcsErhS8iKEUTrwXN/OwgZZbx
	 +84w4aGR9+ciAnU0+ESCgETy5fUsMoJugf5DY2hBB8rUtqXDrUx3LQalHDk5ABzpE7
	 zsQrU2n9880lHmD4gC9Zv14ag00ARbRtnCFhzclR3a39Dcj416pts4HnBNo0Tn2lFx
	 yT5sm+Taqhb9SoUeroVGPXQNrN/tl4Q+JkgLO8ipgd/u8HEKVcOHL2qFK/lKLeloCG
	 feR6qKFPO6cHQ9VCWipPoudRGx6L7ocRKAUG0K+qpU8c+uwpcMpdydH5JsqdK+biOd
	 wEN/1fv3yvcmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9107852245;
	Thu, 10 Dec 2026 18:04:10 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:10 -0600
Subject: [PATCH RFC ath-next 1/3] dt-bindings: net: wireless: ath12k: allow
 ieee80211-freq-limit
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
Message-Id: <20261210-b4-ath12k-of-freq-limit-v1-1-c20839fbc8f5@gmail.com>
References: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
In-Reply-To: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 devicetree@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925849; l=3091;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=nolxtEHcTWMUFSnHxZayWK2g9p5BewwzB66NjzGnpRI=;
 b=GmY3QYj4K3YEXWRAV1ff+XPlVvZoCm8dVDHQnTviprqUhP6f0JFf8FDAZNa79T4RMt2A1wcq6
 v64fsjZ1HiLDjWCHZZywI+YmcwS2dAYk9vgv5dHLOuQKGbKZHpZAnB2
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

The ath12k bindings do not reference ieee80211.yaml, so the wifi node
of an ath12k device cannot carry the common ieee80211-freq-limit
property. The bindings of ath9k, ath10k, ath11k and mt76 allow it.

The property is needed where the firmware and the board data of a
device announce more spectrum than its front end serves. The case at
hand is an IPQ5332 access point with two QCN9274 cards. One of them is
wired for 2.4 GHz only, and its board data announces 2.4, 5 and 6 GHz.

Reference ieee80211.yaml and allow the property in the three ath12k
bindings. The next patch makes the driver read it.

The change and this message were written with Claude, an AI coding
assistant.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml  | 5 +++++
 Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml      | 5 +++++
 .../devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml          | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
index fa64c8aa56f51..bf4d05ab09fbd 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
@@ -52,6 +52,8 @@ properties:
   reg:
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -84,6 +86,9 @@ required:
   - compatible
   - reg
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
index cf3e1fd99c12d..11f64085c7be5 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
@@ -21,6 +21,8 @@ properties:
   reg:
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   firmware-name:
     maxItems: 1
     description:
@@ -73,6 +75,9 @@ required:
   - vddpcie0p9-supply
   - vddpcie1p8-supply
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
index 18cd91e2728cf..3596c69e4172f 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
@@ -22,6 +22,8 @@ properties:
   reg:
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   clocks:
     items:
       - description: XO clock used for copy engine
@@ -210,6 +212,9 @@ required:
   - qcom,smem-states
   - qcom,smem-state-names
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:

-- 
2.43.0


