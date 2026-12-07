Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655758;
	b=XWw//xAJkbR197+RuZTeOJBYUhQWxncgUdRChb/f9h3ov+1WvWz/4kjTFceaUqFRIXAX
	 7K84kNMfGDezyzzJ5OkB3Y2LIcJH+RFPmu3jqzA7GmN8+wQiDkOsN8Aw36XYh0fH+7Fa6
	 qne/VciOhA8jJl+hIHec0qBZHZsZaJhWNtO1RhhYaxIa94WgnAMyMQ1lTWVXmsvl8S5hV
	 4LwuAy0feO4u38puMt8YDtVIMgnD1WBSTt5eUkldKW0oM2W4CXr3L5h37xB47XV2gZ0jO
	 chQ2ek3nEPAPTIKrl5MugOskbsMl0SlKz4kN5Jr6EWGUGf0MpQd4mGEb5G8JYJMNrFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655758;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=lxPmZT0zojng6uTlUGJrsUMiLIQRMF3jKjX83180DSU=;
	b=oAqQSlYOmz9zg+Fj+kiVjW4Mktz849s/tqXqn2s1bYr3wnVfIMvM+rjiv3lODGf5CiXr
	 SjHCXJcq+t6A5opriPkuzv+lfVe8fxbsaXSE2kIh+MZAqCUi0Lr/6WA07TSLMAHYgnUC5
	 fBn/L4XJtGaYGMCnsey6cWlDlQThBOIwtayTp9XpsmCZ9LaSc5TTCYcDPK0odirrokA/K
	 MtCcz5o6xAcTv4sgeO5fvNGAQk5G+k9XvkMPb1+wrW5Xy+0VHlMUcb6UbQiePgP7zr2mt
	 hF9FV561M9SpOYcCnvyQKvC1asnlWu3cC7X6L20+luTCh78ZfWhzVxU54pmXIgiVlPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=FUUMokFW;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7F360A2625
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7F360A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=FUUMokFW
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261207150218e0e3c5755800020774
        for <devicetree@vger.kernel.org>;
        Mon, 07 Dec 2026 16:02:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=lxPmZT0zojng6uTlUGJrsUMiLIQRMF3jKjX83180DSU=;
 b=FUUMokFWeAl72yrfJbY3c6CAbBhBL0PzvYIl8Y61YQwmyFHVSGNCs5zBuotArJT4koP84Z
 1SHq5dCR6aggHBNzi360q6zFjACE+j3vU3a7I8YDosJt11EpUjL7VlgWnpNSQaW2FA/NA4Pi
 aSAKTkaMpU50qq0MIfY/+YvB8cv2qSeLIbqU5uU70G6YajUE5/1mXdBS2z5iwQOofGNm4fyl
 8IsfKKNmzc8KgCBZy47OyjiJn7bgfTOezV9yxXtUopPbkyzfkSAbWb58nnesA8rcPu4LsDiF
 47v9PhugLBqypn8dKItoBTyTsIG9TpxwRTVa1GzQZC38l41uWHIBM0Ig==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Wang Yang <yang.wang-wy@siemens.com>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v3 0/3] drm/panel: simple: Add Goworld TFM19048B panel
Date: Mon,  7 Dec 2026 16:02:03 +0100
Message-ID: <20261207150206.561354-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

Add Goworld TFM19048B panel support into panel-simple driver along
with the required DT bindings documentation, including the vendor
prefix.

Changes in v3:
- Use the module number as compatible: goworld,tfm19048b. ILI6150H6
  is the driver IC of revision A only; the panel was also shipped as
  TFM16701A and TFM17839B, same timing and outline.
- Subtract the sync pulse from the back porches: the datasheet
  counts them from the start of the pulse, Linux from its end, so
  the default mode becomes 1344 x 635 instead of 1345 x 638.
- Set the .size height to 86 mm: the datasheet active area is 85.9 mm
  tall, so 85 rounded down.
- Link to v2: https://lore.kernel.org/r/20261203210545.668975-1-alessandro.zini@siemens.com

Changes in v2:
- Set .bus_flags = DRM_BUS_FLAG_DE_HIGH to match the timing flags.
- Limit hsync_len max to 140 clocks, as in the datasheet.
- Link to v1: https://lore.kernel.org/r/20261125102700.126248-1-alessandro.zini@siemens.com

Alessandro Zini (2):
  dt-bindings: vendor-prefixes: Add Goworld
  dt-bindings: display: simple: Add Goworld TFM19048B panel

Wang Yang (1):
  drm/panel: simple: Add support for Goworld TFM19048B panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 33 +++++++++++++++++++
 3 files changed, 37 insertions(+)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

