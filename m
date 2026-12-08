Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739851;
	b=acU8Rxw7TDYS7JTRlgI/eiHRJCnJJPWZKo0bCyP8WVeS1WcIySL0iQQG5cFjmaLjVYPi
	 IAWSVGCA5SQQNK329a6gLan9SOKPAOqhUj8cXwnkc+2euMnxbD5aG0OHqVnsK0ODxf13s
	 mVKOrVwwIF4oV3nh7St3XQC7KnTUn0P0oHbiY9lHdNekMQoyt45ODZQpdJcYs/i3xW3lQ
	 Tislar5Wq1EVtp+BbZ2YU+XqRKcbz/xuqQsDNE9A5q5geFB3IKlU/3Pgu0eNv2/aK9RaD
	 Mx1TXtPb1ZFHhxxVUhv18eyp5s1R0qcKvWs+olxJaCgR+Tvo10h08DQYpilEI1IO1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
	b=tKR1QRkEDu4YRlmBYHc2iwmPObKUEjfl7WNfjmPRpg7YQWjS3GcXoA+kYZDxWR6oLIx1
	 6x6kv+RsZilUofvEXizZjfx8RgUOihPfXwsZu3rZze+Qj2Ln0MSYpuTaKXYG9qUUaj0vj
	 cHbhSquFTvaHz8BfUNX78vI/LVW24LR2ujQh822frbON3IViHZUZhBAg1jbWC98iCp8ST
	 n6UUpnzFiYvKgVEjtlsNg1mz4Z4U5MWKxx6I8kmlBSsBYXyW2rMbiqFWM7ge3AToQb/7x
	 3xvru91McZ/WQItX9x2vaEV9Pv4XoYive/27SmxNxGrnXx/dMYnv4vx3fXblvCGZvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFdWEvKn;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245A5606A334
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFdWEvKn
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so3327747f8f.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739849; x=1797344649; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
        b=AFdWEvKn8wjQvFA5e30WafBkV+kj/mYDKTvigYNX+lgzEdtTxGXxx48WI/aHlaD2gu
         KDwUuoERPazuYkthEnbsHP9dnhNsgcD/x576exEYU5QTq3EwgcONKDksgQNtEU7jsvGP
         h531IFchSdEm5j+pr91kOT55W5QYTHYJIWbA4EufqppNmM5809IMAMyFTVX0joH/hLUF
         ocWunEtcnFOC8BQutwtrZWQgBmetrJzLLw1gUcSu7jEBqlhdLWrMsqhu7AMTx9dwTc2J
         4dx9NquBm2Gb2tF2ICjx3mTMU/Bwxm72dGRsa+D4vVmszXfhiyi1DhIe9ECm8d1HJppK
         GDjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739849; x=1797344649;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
        b=zo0xotI7UP87T1F1JQ7HRX9U1Iw9XalF2oKcRbNPi/j2m+u1l/7HestBqn3w8SLAPV
         LavqienEKdm6lc9maGCiSzsxY/WVKKVxpw4H9ExB6VFu0EThSrYBxqYegTgvzUnQ9rjL
         l7KYdZdK/19jOf0f8q9fpdcP4GVAsmpmDyC+uvt7maXasmc6GtiFB6TBYvI0+C3dnCWH
         HL1ADCLCNf/J/5pUarQLasJDTW/ggyvtULrXnyzZPrRoA5q6pqyBaTUqCDfqj2uOXIx3
         KbKdJVY7vZ+SX0Wv/5bW6m3QSXZPDNkmZH9+0KZ2mmwDyhd+ck9ZRNQEJMeXouLvuydy
         IWPw==
X-Forwarded-Encrypted: i=1; AL+hErEEgOkIDMMUmF0McmH9VuxPxj27/rha73KNRPvEk5K8aBb9CIJFgJecLEWIv9ZeWAyUWpLHRy2Th3p8@vger.kernel.org
X-Gm-Message-State: AB4q+uErg+X5GwTljbrCMyGsqWfFgzs2OABjKOzmvPpKFHueRJces9jG
	D72VLs9VXMBMZh5L6U7quI7zb/uJdJLdMFdYuj6zly4T2nT9ZbS8AOKVcSxYy9qllMc=
X-Gm-Gg: AZFdTZeSSkg3gi/guhW+wfrLPH75Gy6k9MjDLQU114FcnrWOP0Q85EmEshShpXQ+Mel
	gyigWodf3mD3CUyYqFb/U0uXljXPpfUKcQpikY+xkLVfUIcNvrotD9HSnbF9ersjJMcBLwOL44T
	5ZJzzTQLqhO5TcItDZqqf4bBNGDRu8G45jhBwBe12VPN7RE3LBmr9Y1xxmvHHIO34oeYV5/TipX
	vR0+Ssuok9w6Dp9uwaLb92MQmNqd0d4pqmKDIZKvJCh0MGphlrfwrgMAQurVPsYvEFX3Ho1Ukvc
	jjlg7bLGVZvMXn1wWzhjXs1o+ucGqwT9h+CRtAnCpdN5oUTvtI/oygN6yDGLiXwGg6JQjFljkmT
	ZPwadaf2mqlMDw53Pkk/xKzuukbwimlGmhVy5QF3WEAhA40SCR4L+ARsZj+NqWz0ciZKFlmFlX/
	nfnmlrrQ94Oou3PVHXGOhFfebQUfL+nQdgHE+FNtCU6soChYiKxgWQYDjtREmgmGAICHk4Sazp6
	GudP+hJv2C6pQXTKjWctNKusoqTknxn9QSfeJCUDwtoJuGYbRlmMnWWkTZ2uSjxTZzAO9849xJa
	EZJwInsqNjPLAg4Ng1fCNAJ8qqwN8Ra0xr+EO+ISPV6vvVDAuw==
X-Received: by 2002:a05:6000:2c13:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4d1e291ed3emr27953343f8f.4.1796739849356;
        Tue, 08 Dec 2026 06:24:09 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:07 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 0/2] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Tue, 08 Dec 2026 15:24:03 +0100
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAMTGGsC/33Oyw6CMBAF0F8hXVvTB4/qyv8wLsrQwhhsSYuNh
 vDvAm50ocub3Dl3JhJNQBPJMZtIMAkjercEucsIdNq1hmKzZCKYKDnnko5+QKDxpsqCUdMLOqC
 DMfQUStA2F7ICXZHlfAjG4mOjz5d3jvf6amBcvbXRYRx9eG7bia+9PzOJU0YLrqQtta4PFk49O
 h383oeWrH4SH4LIfz+axCLZhhWgZKU0U1/SPM8vMdc8wRUBAAA=
X-Change-ID: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2080;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=LutbiWeG1opbTjNIqx46v5lZAL0ee1Je7WxZ1Gfqua8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMFYQj3phNmka40n+ro6v7AtcsC/jXgIZPST+8Y
 B0G5A6KJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBQAKCRB33NvayMhJ0aeRD/
 91PV5UnxIiCIUjuHU0XK0Rn5Y1zwocAGlTEoB6wlHfei9pbllLZu2gU+IScvrmS0HLbGTDwhhs8pmY
 cGSb+NCUJMoVWwwc2pau1XfdBr7g+JBWxKYVW1qmw17ikvGz4qa4Gp1QVQZvX6jGRvxnRnf9LFp5Li
 aRj7SYco2iefkTlwmSZ37np41Lj89wDl7aZw1vBX0QJWqt0Rf67AjfPOg8r9bsnw2k4tIrmMHHW0R3
 9BStMJeIZM9oOO6mjKXZil5cFfTSBlF776pxwZVLSxJQ+oq9ERKDjQLvpyNnocvGuWSfDdAqX0OO1b
 mKftJ7XtqEbKQTEKY+hlhw+k1pmqeCdORYuLS38Lrx7EDxqT5FF3hW+b87mnvkVTky+a2Jnl+6jRtL
 jUxyoCJzTJP/5qKukRx2x0BSd2x0gmjutvNVnV9NdNrXXTZxnBMgW3H3+sPUXfFeyXDFbDlrmILVbt
 davQ+SM5qrBfiojGO/2x9T+LBK1ma3EM/uqnRBdHvk4MIs5pkIY3nrhssscs46oznoVkdh20z5pms6
 0/vdz9I0Xamwn6tq8yuLiJhdUQ8xKhYlIYXn0zq+58/1vcJ/gMTitRBKLqoffo+TtEASzu9C9rHkcD
 4sokgAibWocAKDZB+xH39rXeevzxIzbT7ulBvI6YopFBth0fYqromXn+nU5g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the resources available to power
the pinctrl differs, and the LPI pinctrl power is controlled
with power domains instead of DSP clocks.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Fix bindings according to review
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-pinctrl-v2-0-fd05c8378a08@linaro.org

Changes in v2:
- Simplified bindings change
- Driver update to use all power domains
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           |  9 +++++
 2 files changed, 50 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

