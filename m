Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875411;
	b=A3xpoH1KBrq7LL+WzwyD97e/6Ab9+bb2A+a5YAaCoSoo3y4aGcSCdxlHvjUSeMc9hJ5t
	 uHvgino77c0HURU7yXZwaRgFOASyL7g90w9lQVSpzat62WgxW80vwgXHMAbp0YfgdrGXA
	 MEd9K7WVbFb3NTgxHPFw5z2wCAYmEErKhFLd8zHpjCeZ0zp5kco56kA06hSR1yfJZV3wY
	 t2E9yYnuof9cMnxCwyYfNytPi2sbyyFL0oicW7yf5t7emGJEwSqMXAYgKDs9NrdqXSVx2
	 CubaBx6NPiAkF840c3w2W9SKo8+s56IaNvXZyfDUCwMtORC4SFEBhFKRo0+AYnRVWYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875411;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=KZFhhdeMGarh+8yNV1o8ajJqI2UZbU5dInRYJocD8RnlYq/x7M6sQF/66zRVrbiHBkqi
	 ErSQuihphd+fNp6lbQ/xvdJzMd+Qlayi08NQI993qE3CWFVP0SIV8YWL77QikDC6ektAT
	 ifSK1SiFGa0kzOoDye2NuOms1B5qRrBKK10w425pq8+zDzEsJWxlAXljSyZnDrS3WIHXx
	 EQLnZ3rTb47/Dspt5jZcGov2vJmU04Bg9kxkEiH0mWt/QAn2+P2gcFKN3A6VorcQnVVHN
	 r+Z4GFOhidCeF00YZbOqfGczZWwn4BwacPCSCSb4tOJYGZxjUOqHYUGrHek+xTz7o5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3D0608EBFA
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3D0608EBFA
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so268795e9.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=X8UGWGbKj20crvH+mntVc79mGjQS7wtIh+Cs6qflTnmx23Qeb+B088QNHYbh5FEbhe
         te0TsY1txIsYiViXNOgWVjhQCkwRr8aX0DoHdVvGkRxZvVYmhY+WhSfxHZuOLPhN6RBB
         vYS7/34WuXsWvlMGYllpF5UzmhKUGfTrE70FhgBpXFkZH44nfu4zyZ67yYXry4B0Xgcz
         QPF+Nb/4ecdg7ziOucvzeh+HEECYiqYrO9P/HQfVlwBVKJQkJk51kMqT5w1GQfndkRO4
         hWiW268FRc7QhetbfpZmWvTgtN8NeOZRcYrzrW5LBIGikLCphEjBDv4sE3/6RKYxDRfn
         Y0wQ==
X-Forwarded-Encrypted: i=1; AL+hErGZPVc82Olh4eUGnCSLt2JmE2t63KiUKxXJMaWlDmx4YcWOj7KxG7O7pgM4NF7r4d/JotCM+yncNPRC@vger.kernel.org
X-Gm-Message-State: AB4q+uHa9kz/PauZARj0h1fuVwIqa1IzVEkfov5HqZuXLGzH0TE1NmVx
	ZLIF+XmtZm1HMxUbRUVSpX94W+ShVUG7yZvNTOvV5QoMk27QVuG94ZOl
X-Gm-Gg: AZFdTZc7fpGhII5nTT1xj57HCjpXUUAjwYj0QxHmWyPA8SngmdINjTg5osWLyMX+PTi
	3xz/x2nc5AEM4XELRGE/TwDw34HJEggLL5GoazglvPiXXBb0lKeO+2mdtFziNOcsvqSxsKtmMbS
	Zcp5vaVi6YculKAPqiT17QJVBIcvVSm2JOqWgqFOEM4ZENqceKEEc7KHAWiF7JKRFl1pvEwKhSv
	rcBulpxBRB7j+gB9Nj+BySnNyMmEVmbkKqEKUJVfgVCp6pvmuUjM3pCiiFo9a2kWeDy3uPbH+7j
	YeHAfxhE5lL3Wc19mFVotXvat8ISKuokDObOcF3YYASAMgmPpQ0v4JSbOifkffFWXzIZWISK5jj
	4MLACMzeCQD0bAOSWtff7h2HHHAhZwky6rgSqzpZ/hJ3Sn1WXWD9UgD3zs75LjhTN5NstGsDrzH
	BvThR+nVzifi2VgKwhav0ZfSV+yAQogLQg/idjUn8a+UGuZKhwbRpprFaAR7gCBmMkiS7QWNR7A
	IxcjrMAvizjqNL2/F20xVYmpMlGGyOnq6uOGmR7siUDP+ccoZdMsuT2DaHywwvtlNtscn1Iswk7
	T/uB9yhspPovpt1pfVipMZDzQ0P6QMH9bEbqCNi/FQleUL4HwSTBZSvW9BHrypqQRRTSv/tciuX
	1f59b+dF0HUkQBpTzdoImo3b6SEiaE9EihOispnI8JFWsIg==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas
